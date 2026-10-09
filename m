From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 09:35:39 +0000
Message-ID: <572074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the Agda package infrastructure aware of [Mikan](https://codeberg.org/1lab/mikan), a fork of Agda:

- do not add `--with-compiler` to the wrapper when using Mikan (compilation is not supported)
- ~~add `--defaults-file` to the wrapper when using Mikan~~ use `AGDA_DIR` instead, see below
- add `.mki` to the list of recognised extensions for installing built libraries
- rename the main package in the package set from `agda` to `${Agda.meta.mainProgram}` and expose `withPackages` directly
- make `agdaPackages.lib.interfaceFile` behave correctly for Mikan (note that this function isn't used anywhere in nixpkgs)

Note that this does not package Mikan itself (yet) nor any of its library ports. It is meant to allow using the Mikan flake with an overlay like the following:

```nix
final: prev: {
  mikanPackages = (final.agdaPackages.override {
    Agda = inputs.mikan.packages.${final.stdenv.hostPlatform.system}.default;
  }).overrideScope (pfinal: pprev: {
    # use the Mikan port of the cubical library https://codeberg.org/1lab/agda-cubical
    cubical = pprev.cubical.overrideAttrs (old: {
      version = "0.9-mikan";
      src = final.fetchFromCodeberg {
        owner = "1lab";
        repo = "agda-cubical";
        rev = "383f7e46822309451e4277f80c98f664358aa116";
        hash = "sha256-XCqC5DaG7aX3YN3STEbBark51y8Zic1nS/W+m0eC8D0=";
      };
    });
    # see also https://codeberg.org/amyliao/agda-stdlib and https://codeberg.org/amyliao/agda-categories
  });
  inherit (final.mikanPackages) mikan;
}
```

One can then install e.g. `mikan.withPackages (ps: [ ps.cubical ps._1lab ])` (remembering to use the [mikan](https://mikan.cachix.org) and [1lab](https://1lab.cachix.org) binary caches).

## Things done

Built `agda.tests.agda` on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572074
base-commit: 55b64f6f6db46679639a19f972186b4583a2bef6
