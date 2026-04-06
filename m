From: "m-bou" <m-bou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: 2.1.88 returns error 404
Date: Mon, 06 Apr 2026 11:27:24 +0000
Message-ID: <507045.c4191973649@nixpkgs.nixlore.dev>
In-Reply-To: <507045@nixpkgs.nixlore.dev>
References: <507045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507045#issuecomment-4191973649
X-GitHub-Login: m-bou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I use to base my packages on **nixos-unstable**. My workaround was to only import claude-code from **nixpkgs-unstable** .

Here is my flake configuration.

### flake.nix
```
  inputs = {
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

outputs =
    inputs@{
      <your-inputs>
    }:
    {
      nixosConfigurations.<your-user> = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; }; # This passes all inputs to modules
        modules = [
          home-manager.nixosModules.home-manager
          {
            home-manager.extraSpecialArgs = { inherit inputs; };
            ...
          }
        ];
      };

```
### home.nix
```
{ pkgs, inputs, ... }:
let
  unstablePkgs = import inputs.nixpkgs-unstable {
    system = pkgs.system;
    config.allowUnfree = true;
  };
in
{
  home.packages = with pkgs; [
    unstablePkgs.claude-code
  ];

  programs.claude-code = {
    enable = true;
    package = unstablePkgs.claude-code;
  };
}

```
