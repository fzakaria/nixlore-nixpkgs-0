From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Tue, 05 Aug 2025 09:38:53 +0000
Message-ID: <431034.c3154350068@nixpkgs.nixlore.dev>
In-Reply-To: <431034@nixpkgs.nixlore.dev>
References: <431034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431034#issuecomment-3154350068
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `pkgs.veloren` to `environment.systemPackages` of my NixOS system.

The top level is a `flake.nix`:
```nix
{
  inputs = {
    nixpkgs.url = "flake:nixpkgs/nixos-unstable";
    nixos-hardware.url = "flake:nixos-hardware";
    home-manager = {
      url = "flake:home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-hardware,
      home-manager,
      ...
    }@inputs:
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
      nixosConfigurations.system = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = inputs;
        modules = [
          (
            { config, pkgs, ... }:
            {
              nixpkgs.config.allowUnfree = true;
              nixpkgs.config.permittedInsecurePackages = [
                ,,,
              ];
            }
          )
          ./hardware-configuration.nix
          ./configuration.nix
          ./app-desktop.nix
          ./app-development.nix
          ./app-games.nix
          nixos-hardware.nixosModules.asus-zephyrus-ga402
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.redacted = import ./home/redacted;
          }
        ];
      };
    };
}
```

`app-games.nix` is:
```nix
{ pkgs, ... }:
{
  environment.systemPackages = (
    with pkgs;
    [
      ,,,
      veloren
    ]
  );

  programs = {
    ,,,
  };

  services = {
    ,,,
  };

  networking.firewall = {
    ,,,
  };
}
```

Then I run: `sudo nixos-rebuild build --flake .#system` and `sudo nixos-rebuild boot --flake .#system`
