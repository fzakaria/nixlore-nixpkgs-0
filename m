From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 20:47:49 +0000
Message-ID: <455362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve laziness of `buildPython*` build-helper functions, by adding `override` unconditionally instead of via `optionalAttrs (f ? override)`.

Checking if `f` contains `override` causes it to be strictly evaluated. The check is also uneccessary because we know `makeOverridablePythonPackage` is always supplied a `callPackage`-result (either `callPackage ./mk-python-derivation.nix { }` or the python2 equivalent), so `override` should always be present in `f`.

This should resolve issues like `pkgsCross.ghcjs.buildPackages.nixpkgs-openjdk-updater` on staging right now (ff5098e3056110b7d40e49151248f90e43a6c7e1).

Original description

This change fixes two kinds of issues:

1. Fixes evaluation if `result` is neither a function nor an attribute set (which the code at least allowed before #366593).
2. Fix evaluation of buildPython* based packages in certain splicing situations by being lazier. An example of this is pkgsCross.ghcjs.buildPackages.nixpkgs-openjdk-updater on staging right now (ff5098e3056110b7d40e49151248f90e43a6c7e1). Apparently, a change that is not part of master, caused this to manifest on staging.

   By moving the addition of the set with .override inwards, we are able generating the outer __spliced set without forcing result, so we can actually access splices that don't throw.

cc @wolfgangwalther @alexfmpe

---
GitHub: https://github.com/NixOS/nixpkgs/pull/455362
base-commit: bb11978177f511514a361bb300787aaa914535c1
