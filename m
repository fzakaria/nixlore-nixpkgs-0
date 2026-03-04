From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Wed, 04 Mar 2026 19:15:42 +0000
Message-ID: <496047.c3999645941@nixpkgs.nixlore.dev>
In-Reply-To: <496047@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#issuecomment-3999645941
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my own config, I take a different approach and generate a `library.xml` file. This lets me:

1. Declare my ZIMs and where to get them.
2. Give my ZIMs specific names.

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.kiwix;
  mkLibrary =
    library:
    pkgs.runCommandLocal "library.xml"
      {
        nativeBuildInputs = [ cfg.package ];
        zims = pkgs.linkFarm "zims" (
          lib.mapAttrsToList (name: path: {
            name = "${name}.zim";
            inherit path;
          }) library
        );
      }
      ''
        for zim in $zims/*; do
          kiwix-manage "$out" add "$zim"
        done
      '';
in
{
  options.services.kiwix = {
    // ...
    library = lib.mkOption {
      type = lib.types.attrsOf lib.types.pathInStore;
      default = {
        nix = pkgs.fetchurl {
          url = "https://download.kiwix.org/zim/devdocs/devdocs_en_nix_2026-01.zim";
          hash = "sha256-QxB9qDKSzzEU8t4droI08BXdYn+HMVkgiJMO3SoGTqM=";
        };
      };
    };

    library_xml = lib.mkOption {
      type = lib.types.pathInStore;
      readOnly = true;
    };
  };

  // ...
```

This may be a bit too opinionated, but I figured I'd show you an alternative.
