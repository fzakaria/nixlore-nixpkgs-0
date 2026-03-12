From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 12 Mar 2026 10:14:50 +0000
Message-ID: <452306.rc2923588656@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2858474267@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2858474267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2923588656
X-GitHub-Login: Acture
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

The current unsupportedHardeningFlags logic only covers flags modeled as hardening flags. That is not the full set of arguments injected into flang.

In particular, I tried moving the filtering into cc-wrapper, but flang was still receiving -frandom-seed, so this does not appear to be controlled by the current hardening-flag path.

More generally, the existing unsupported-hardening mechanism does not cover all wrapper/setup-hook injected flags, while flang is sensitive to some of those non-hardening flags as well. That is the gap this adapter is trying to handle.

flang-18 does not silently ignore them; it explicitly rejects them and fails the compilation.
