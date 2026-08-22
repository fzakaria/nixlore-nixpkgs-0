From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writers.writeRustBin fails to cross compile
Date: Sat, 22 Aug 2026 15:45:01 +0000
Message-ID: <555431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555431
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling `pkgs.pkgsCross.<arch>.writers.writeRustBin` should allow cross-compiling for alternate architectures.  However, it fails because it uses `pkgs.rustc` and `pkgs.gcc` instead of `buildPkgs.rustc` and `stdenv.cc`.  For reference the current implementation is below:

https://github.com/NixOS/nixpkgs/blob/a6a700b204d7808323e7e23daf9fecd0a31cb585/pkgs/build-support/writers/scripts.nix#L1022-L1041

I got cross compilation working by calling with the following extra arguments and flags:
```
writers.writeRustBin "wg-endpointd" {
  rustc = buildPackages.rustc;
  rustcArgs = [
    "--target"
    stdenv.hostPlatform.rust.rustcTarget

    # rustc uses this over the environment variable with pkgs.gcc hardcoded into it.
    "-C"
    "linker=${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}cc"}"
  ];
} ./script.rs

I think making these default arguments wouldn't change the default behavior of the writer, but would allow the writer to successfully cross-compile.  They of course could be override-able arguments if the behavior needed to be changed externally.

I noticed that `writeHaskell` and `writeNim` seem to have the same defect, but I don't use either of those.

Disclaimer: I used Claude to help figure this out, but I tested all the above myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555431
