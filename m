From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.plasticscm-client-core: improve eval failure
Date: Sun, 28 Dec 2025 16:56:42 +0000
Message-ID: <474447.c3694885713@nixpkgs.nixlore.dev>
In-Reply-To: <474447@nixpkgs.nixlore.dev>
References: <474447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474447#issuecomment-3694885713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't you put a `throw` fallback in `libgcc.lib` itself? I guess there are some other instances and it looks weird to add this pattern everywhere
 
`libgcc` is `null` as an attribute istself:

```
nix-repl> pkgsLLVM.libgcc
null
```

`libgcc` is relied to be a non-throw in a few places:

```
$ git grep -P 'libgcc.* or' | cat
pkgs/build-support/cc-wrapper/default.nix:            '') (toList (gccForLibs.libgcc or [ ]))
pkgs/by-name/bu/buck2/package.nix:    stdenv.cc.cc.libgcc or null
pkgs/by-name/di/discord-gamesdk/package.nix:  buildInputs = [ (stdenv.cc.cc.libgcc or null) ];
pkgs/by-name/re/realvnc-vnc-viewer/linux.nix:    stdenv.cc.cc.libgcc or null
pkgs/development/interpreters/python/pypy/prebuilt.nix:    stdenv.cc.cc.libgcc or null
pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix:    stdenv.cc.cc.libgcc or null
pkgs/development/libraries/glibc/multi.nix:        (glibc64.libgcc or null)
pkgs/development/libraries/glibc/multi.nix:        (glibc32.libgcc or null)
pkgs/development/mobile/androidenv/tools.nix:      stdenv.cc.cc.libgcc or null # fix for https://github.com/NixOS/nixpkgs/issues/226357
pkgs/tools/admin/pulumi-bin/default.nix:  buildInputs = [ stdenv.cc.cc.libgcc or null ];
pkgs/top-level/all-packages.nix:  libgcc = stdenv.cc.cc.libgcc or null;
```
