From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.gcc
Date: Thu, 22 Oct 2026 21:12:50 +0000
Message-ID: <577062.c6351431864@nixpkgs.nixlore.dev>
In-Reply-To: <577062@nixpkgs.nixlore.dev>
References: <577062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577062#issuecomment-6351431864
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra doesn’t try to build the package.

It *does* build them, via the cross tests defined in `pkgs/top-level/release-cross.nix`. Amongst the affected things are *all* of the glibc-based cross-built `bootstrapTools`, since those need a cross-compiled GCC, and anything that uses `clang` for cross without `useLLVM` enabled (AFAICT).

https://hydra.nixos.org/eval/1829622?filter=bootGCC&compare=1829582&full=#tabs-now-fail
Cross-compiled glibc-targeting GCC for aarch64-linux: https://hydra.nixos.org/build/347461049
