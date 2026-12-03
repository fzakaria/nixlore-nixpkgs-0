From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc622Bootstrap: support aarch64-linux and riscv64-linux,haskell.compiler.ghc622Bootstrap: time out only compiles that can fall back
Date: Thu, 03 Dec 2026 21:12:11 +0000
Message-ID: <595759.rc4791560776@nixpkgs.nixlore.dev>
In-Reply-To: <595759.rc4781982770@nixpkgs.nixlore.dev>
References: <595759@nixpkgs.nixlore.dev> <595759.rc4781982770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595759#discussion_r4791560776
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
> @@ -25,6 +25,15 @@
> [...]
>  let
>    files = "${ghc-bootstrap-src}/ghc622";
> +  arch = stdenv.hostPlatform.parsed.cpu.name;
> +  platform = "${arch}-unknown-linux";
> +
> +  # 6.2.2 predates AArch64 and RISC-V: its configure entries and the runtime's
> +  # heap address
> +  platformPatches = lib.optionals (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64) [

It is unregisterised.  6.2.2 has no configure flag for it: tree.nix configures with `--enable-hc-boot --enable-hc-boot-unregisterised`, and inst.nix sets `GhcUnregisterised = YES` in `mk/build.mk`.

The patches are still needed.  configure stops with "Unrecognised platform" on any architecture missing from its table, and the runtime picks its heap address per architecture in `MBlock.h`.  Without that, the heap comes from an unhinted mmap outside the window the megablock map covers, and `getMBlocks` fails at startup.  Neither is a backport: one copies the x86_64 configure entry, the other extends one `#if`.
