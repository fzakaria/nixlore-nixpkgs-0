From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: only patch Python scripts for native compilation to prevent infinite recursion
Date: Tue, 17 Nov 2026 20:09:29 +0000
Message-ID: <589599.rc4605127660@nixpkgs.nixlore.dev>
In-Reply-To: <589599.rc4603773373@nixpkgs.nixlore.dev>
References: <589599@nixpkgs.nixlore.dev> <589599.rc4603773373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589599#discussion_r4605127660
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -139,9 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs =
>      lib.optionals
>        # python3 is only used to patch shebangs for helper scripts, only include it if possible
> -      (havePython3 && !stdenv.hostPlatform.useLLVM)
> +      (havePython3 && stdenv.hostPlatform == stdenv.buildPlatform)

Yeah - I'm not sure it's needed (`pkgsLLVM` now works when it didn't before, even without explicit mention of `useLLVM`), but we can be maximally defensive to prevent any issues.
