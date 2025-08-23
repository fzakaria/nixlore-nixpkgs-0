From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: R
Date: Sat, 23 Aug 2025 17:13:38 +0000
Message-ID: <433986.c3217184310@nixpkgs.nixlore.dev>
In-Reply-To: <433986@nixpkgs.nixlore.dev>
References: <433986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433986#issuecomment-3217184310
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide more context about what you're trying to build and if it's not already available in nixpkgs?

There is a brief note about this in the [nix wiki entry on R](https://wiki.nixos.org/wiki/R#Install_an_R-package_from_GitHub).

Many bioconductor packages are available directly in nixpkgs (e.g. `pkgs.rPackages.S4Arrays`). If you need something that's not available in nixpkgs, you can build the tarballs from source with `rPackages.buildRPackage`. For instance:
```nix
let
  pkgs = import <nixpkgs> { };
  customPackage = pkgs.rPackages.buildRPackage {
    name = "S4Arrays";
    src = pkgs.fetchurl {
      url = "https://www.bioconductor.org/packages/release/bioc/src/contrib/S4Arrays_1.8.1.tar.gz";
      hash = "sha256-8f2oA0xgwI6CucXbMU1yJC4W6tiVMcDAk8D3Ur3zxw8=";
    };
    buildInputs = with pkgs.rPackages; [
      pkgs.R
      Matrix
      abind
      BiocGenerics
      S4Vectors
      IRanges
      crayon
    ];
  };
in
pkgs.mkShell {
  packages = with pkgs.rPackages; [
    pkgs.R
    Matrix
    abind
    BiocGenerics
    S4Vectors
    IRanges
    crayon
    customPackage # the package we build from source.
  ];
}
```
Hope that's somewhat helpful.
