From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 12 Mar 2026 09:36:27 +0000
Message-ID: <452306.rc2923383035@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2858474267@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2858474267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2923383035
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -479,14 +479,96 @@ makeScopeWithSplicing' {
> [...]
> +              while (($# > 0)); do
> +                local arg="$1"
> +
> +                if [[ "$arg" == "-nostdlibinc" ]] || \
> +                  [[ "$arg" == -frandom-seed=* ]] || \
> +                  [[ "$arg" == -fmacro-prefix-map=* ]] || \
> +                  [[ "$arg" == "-mno-omit-leaf-frame-pointer" ]] || \
> +                  [[ "$arg" == "-Werror=unguarded-availability" ]]; then

I'm a bit confused.  cc-wrapper/default.nix is already full of stuff to limit hardening flags based on target/compiler.  Why doesn't that work for Fortran?
