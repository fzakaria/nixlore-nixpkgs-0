From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `luaPackages` are not spliced correctly
Date: Sun, 18 Jan 2026 22:42:31 +0000
Message-ID: <481454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following (Choose a platform as you wish..):

```
nix why-depends --precise -f. pkgsCross.armv7l-hf-multiplatform.{lua54Packages.cjson,buildPackages.runtimeShellPackage.out}
```

Shows:

```
/igkq2v1n6kzlg4ph1grchggd9svykway-lua5.4-lua-cjson-2.1.0.10-1-armv7l-unknown-linux-gnueabihf
└───bin/json2lua: …#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e.PATH=${P…
    → /lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3
```

Which means the executables in this package are referring to build platform's Bash, instead of the host platform's `runtimeShellPackage`.

This issue is very similar to:

- https://github.com/NixOS/nixpkgs/issues/211340
- https://github.com/NixOS/nixpkgs/issues/480392

But it seems a bit more severe here because normal `python3Packages` with executables are getting wrapped properly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481454
