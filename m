From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwenhywfar: 5.12.1 -> 5.14.1; aqbanking: 6.6.1 -> 6.8.2
Date: Thu, 08 Jan 2026 14:31:37 +0000
Message-ID: <470262.c3724141950@nixpkgs.nixlore.dev>
In-Reply-To: <470262@nixpkgs.nixlore.dev>
References: <470262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470262#issuecomment-3724141950
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several German banks stopped supporting MT940 transaction formats by the end of November and switched to CAMT version 08 (see the headline on https://vrkennung.de/ or https://aquamaniac.de/rdm/projects/aqbanking/wiki/Camt_2025_11).  Current NixOS stable aqbanking-6.6.1 does not yet support that (support was only added with aqbanking-6.8.0).  Could this please be backported to NixOS 25.11?  I can confirm that the following (excerpt from `flake.nix`) makes NixOS stable gnucash-5.14 work again for me:
```nix
{
  inputs = {
    nixpkgs.url = "flake:nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "flake:nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      ...
    }@inputs:
    {
      nixosConfigurations.system = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = inputs;
        modules = [
          (
            {
              ...
            }:
            {
              nixpkgs.overlays = [
                (self: super: {
                  aqbanking = nixpkgs-unstable.legacyPackages.${super.stdenv.hostPlatform.system}.aqbanking;
                  gwenhywfar = nixpkgs-unstable.legacyPackages.${super.stdenv.hostPlatform.system}.gwenhywfar;
                })
              ];
            }
          )
        ];
      };
    };
}
```
