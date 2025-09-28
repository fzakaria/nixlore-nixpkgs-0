From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Sun, 28 Sep 2025 17:28:18 +0000
Message-ID: <443671.c3343929215@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3343929215
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-djds-ceph.url = "github:djds/nixpkgs/pkgs/by-name/ce/ceph";
  };

  outputs =
    {
      nixpkgs,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      pks = import nixpkgs {
        inherit system;

        overlays = [
          ({
             inputs,
             system,
             ...
           }:
           # https://github.com/NixOS/nixpkgs/issues/442652
           _final: _prev: {
             inherit (inputs.nixpkgs-djds-ceph.legacyPackages.${system})
               ceph
               ceph-client
               ;
          })
        ];
      };
    in
    {
      ...
    };
}
```
