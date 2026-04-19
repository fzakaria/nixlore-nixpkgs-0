From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 5.2.0, maintainers: add different-error
Date: Sun, 19 Apr 2026 14:58:33 +0000
Message-ID: <477174.c4276164322@nixpkgs.nixlore.dev>
In-Reply-To: <477174@nixpkgs.nixlore.dev>
References: <477174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477174#issuecomment-4276164322
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to use this package for connecting with nordvpn?

This snippet points to the nordvpn branch that contains both the package and the module:

```nix
  # flake.nix
  {
    inputs = {
      nixpkgs.url = "nixpkgs/nixos-25.11";
      nixpkgs-nordvpn.url = "github:different-error/nixpkgs/nordvpn";
    };

    outputs = { nixpkgs, nixpkgs-nordvpn, ... }: {
      nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          "${nixpkgs-nordvpn}/nixos/modules/services/networking/nordvpn.nix"
          {
            nixpkgs.overlays = [
              (final: prev: {
                nordvpn = (import nixpkgs-nordvpn {
                  system = "x86_64-linux";
                  config.allowUnfree = true;
                }).nordvpn;
              })
            ];
          }
        ];
      };
    };
  }

  # configuration.nix
  {
    services.nordvpn.enable = true;
    users.users.myuser.extraGroups = [ "nordvpn" ];
    documentation.nixos.enable = false;
  }
```
