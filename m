From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: R
Date: Sat, 23 Aug 2025 21:55:34 +0000
Message-ID: <433986.c3217435325@nixpkgs.nixlore.dev>
In-Reply-To: <433986@nixpkgs.nixlore.dev>
References: <433986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433986#issuecomment-3217435325
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how it's listed in [nixos search](https://search.nixos.org/packages?channel=25.05&query=rPackages.org_Hs_eg_db). Periods in a package name are replaced with underscores so searching for the "org.Hs.eg.db" comes up blank.

You can use the same pattern to build from source or just reference from nixpkgs with correct dependencies:
```nix
let
  pkgs = import <nixpkgs> { };
  customPackage = pkgs.rPackages.buildRPackage {
    name = "org.Hs.eg.db";
    src = pkgs.fetchurl {
      url = "https://bioconductor.org/packages/release/data/annotation/src/contrib/org.Hs.eg.db_3.21.0.tar.gz";
      hash = "sha256-NJTd7Aec9X9jp6MtxdWIJbN2IYYxEy98SUd+q0i/McU=";
    };
    buildInputs = with pkgs.rPackages; [
      pkgs.R
      AnnotationDbi
    ];
  };
in
pkgs.mkShell {
  packages = with pkgs.rPackages; [
    pkgs.R
    AnnotationDbi
    org_Hs_eg_db # You can pull from nixpkgs or use the "customPackage" version. Either should work.
    # customPackage
  ];
}
```
You can drop that in a `default.nix` file and use `nix-shell` to get an R installation with that single Bioconductor package.
