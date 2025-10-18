From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capstone_4, edb: fix build failure with cmake 4
Date: Sat, 18 Oct 2025 19:38:53 +0000
Message-ID: <452783.c3418763482@nixpkgs.nixlore.dev>
In-Reply-To: <452783@nixpkgs.nixlore.dev>
References: <452783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452783#issuecomment-3418763482
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question must be raised - is there any need for `capstone_4` any more? It's only reverse dependencies seem to be its own python library.

```sh
> rg capstone_4
pkgs/top-level/python-packages.nix
2345:  capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
2346:    inherit (pkgs) capstone_4;

pkgs/top-level/all-packages.nix
1835:  capstone_4 = callPackage ../development/libraries/capstone/4.nix { };

pkgs/development/tools/misc/edb/default.nix
8:  capstone_4,
41:    capstone_4

pkgs/by-name/ze/zepp-simulator/package.nix
36:  capstone_4,
103:    capstone_4

pkgs/development/python-modules/capstone/4.nix
4:  capstone_4,
13:  inherit (capstone_4) version src;
15:  sourceRoot = "${capstone_4.src.name}/bindings/python";
27:    ln -s ${capstone_4}/lib/libcapstone${stdenv.targetPlatform.extensions.sharedLibrary} prebuilt/
28:    ln -s ${capstone_4}/lib/libcapstone${stdenv.targetPlatform.extensions.staticLibrary} prebuilt/
```

I am not sure about that, as `edb` seem to depend on it too (and `zepp-simulator`, but only for aarch64-linux target).
