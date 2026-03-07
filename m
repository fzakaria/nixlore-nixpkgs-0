From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Sat, 07 Mar 2026 08:17:16 +0000
Message-ID: <452306.rc2899288213@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2858474267@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2858474267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2899288213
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

In my opinion, silently dropping flags is not working, and it's difficult to know as a reviewer/maintainer that promised future work will actually happen.
