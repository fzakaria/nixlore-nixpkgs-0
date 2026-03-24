From: "syudoer" <syudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Tue, 24 Mar 2026 17:24:39 +0000
Message-ID: <489883.c4120024114@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4120024114
X-GitHub-Login: syudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/351797dd-774f-4200-9b70-e4dbe7ad1df7
https://github.com/user-attachments/assets/aeaad6bf-00f5-43ac-9c4c-b1f157d2040d
(It's stuck)

My flake.nix:
```
{
  description = "NixOS configuration";

  inputs = {
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-25.05";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-throne.url = "github:TomaSajt/nixpkgs/throne";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";
      root = ./.;
    in
    {
      nixosConfigurations.default = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs root; };
        modules = [
          {
            disabledModules = [ "programs/throne.nix" ];
            imports = [
              "${inputs.nixpkgs-throne}/nixos/modules/programs/throne.nix"
            ];
            nixpkgs.overlays = [
              (final: prev: {
                throne = inputs.nixpkgs-throne.legacyPackages.${system}.throne;
              })
            ];
          }
          hosts/default/configuration.nix
          home-manager.nixosModules.home-manager
        ];
      };
    };
}
```
and in hosts/default/configuration.nix there is
```
programs.throne.enable = true;
```
