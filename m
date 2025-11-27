From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/oink: removed options prevent evaluation
Date: Thu, 27 Nov 2025 05:34:33 +0000
Message-ID: <465428.c3584279551@nixpkgs.nixlore.dev>
In-Reply-To: <465428@nixpkgs.nixlore.dev>
References: <465428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465428#issuecomment-3584279551
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible even with just

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, pkgs, ... }:
            {
              imports = [ "${modulesPath}/profiles/minimal.nix" ];

              boot.loader.grub.enable = false;
              fileSystems."/".device = "nodev";
              nixpkgs.hostPlatform = "x86_64-linux";
              system.stateVersion = "25.11";

              # custom config here
              services.oink = {
                enable = true;
                apiKeyFile = pkgs.emptyFile;
                secretApiKeyFile = pkgs.emptyFile;
              };
            }
          )
        ];
      };
    };
}
```

The problem is that the module is `toJSON`-ing the entire settings option - and the "removed" options are part of that attrset - so it will _always_ error. I don't know how this PR got accepted.
