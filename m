From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc622Bootstrap: support aarch64-linux and riscv64-linux,haskell.compiler.ghc622Bootstrap: time out only compiles that can fall back
Date: Thu, 03 Dec 2026 08:38:33 +0000
Message-ID: <595759.rc4781982770@nixpkgs.nixlore.dev>
In-Reply-To: <595759.patch.309b391554d8@nixpkgs.nixlore.dev>
References: <595759@nixpkgs.nixlore.dev> <595759.patch.309b391554d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595759#discussion_r4781982770
X-GitHub-Login: AlexandreTunstall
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

Have you considered instead using unregisterised GHC for as-of-yet unsupported architectures?
That would probably be simpler than backporting patches.
