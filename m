From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: remove openssl_1_1, mark as broken with RS3
Date: Sat, 13 Jun 2026 09:51:33 +0000
Message-ID: <531289.c4698176631@nixpkgs.nixlore.dev>
In-Reply-To: <531289@nixpkgs.nixlore.dev>
References: <531289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531289#issuecomment-4698176631
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, RS3 itself does not work without it. What would this mean for its users, they have to pin it to an older nixpkgs version?

Yes, here is a quick snippets for users who are unsure how to do that, but feel free to ask for additional help:

with flakes
```nix
# file: flake.nix
{
  inputs.nixpkgs-bolt-launcher.url = "github:NixOS/nixpkgs/nixos-26.05";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; # or the latest stable, currently nixos-26.05

  outputs =
    { nixpkgs-bolt-launcher, nixpkgs, ... }@inputs:
    {
      nixosConfigurations.yourSystem = nixpkgs.lib.nixosSystem {
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
        ];
        specialArgs = { inherit inputs; };
      };
    };
}
```
```nix
# file: configuration.nix
{ inputs, pkgs, ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      bolt-launcher =
        let
          pkgs-bolt-launcher = import inputs.nixpkgs-bolt-launcher {
            inherit (pkgs.stdenv.hostPlatform) system;
            config.permittedInsecurePackages = [
              "openssl-1.1.1w"
            ];
          };
        in
        pkgs-bolt-launcher.bolt-launcher;
    })
  ];

  environment.systemPackages = with pkgs; [
    (bolt-launcher.override { enableRS3 = true; })
  ];
}
```
Also if RS3 is used by many people with Nix, someone should consider maintaining it outside nixpkgs with the old `openssl_1_1` for example in their own [NUR](https://github.com/nix-community/nur).
