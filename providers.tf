terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "stockroom-tfstate-rg"
    storage_account_name = "stockroomtf17742"
    container_name       = "tfstate"
    key                  = "stockroom.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "2797241a-6b42-46fe-91b3-3193315b5643"
  use_cli         = true
}