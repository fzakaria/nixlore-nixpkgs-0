From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: Can't set default locale
Date: Wed, 24 Sep 2025 17:57:10 +0000
Message-ID: <445666.c3330056086@nixpkgs.nixlore.dev>
In-Reply-To: <445666@nixpkgs.nixlore.dev>
References: <445666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445666#issuecomment-3330056086
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seriously can't reproduce your issue.

Try `nixos-rebuild build .#test` with the below. This should hit 554be6495561ff07b6c724047bdd7e0716aa7b46 or newer. It builds without error.

Although it seems redundant to put the default locale in `i18n.extraLocales` 🤷 

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, ... }:
            {
              imports = [ "${modulesPath}/profiles/minimal.nix" ];

              boot.loader.grub.enable = false;
              fileSystems."/".device = "nodev";
              nixpkgs = {
                hostPlatform = "x86_64-linux";
              };
              system.stateVersion = "24.05";

              users = {
                mutableUsers = false;
                users.test = {
                  password = "meow";
                  isNormalUser = true;
                  group = "wheel";
                  createHome = true;
                };
              };

              # custom config here
              i18n.defaultLocale = "eo";
              i18n.extraLocales = [ "eo/UTF-8" "en_US.UTF-8/UTF-8" ];
              console.useXkbConfig = true;
            }
          )
        ];
      };
    };
}
```
