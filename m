From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Sat, 07 Mar 2026 10:41:25 +0000
Message-ID: <452306.rc2899501960@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2858474267@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2858474267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2899501960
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

I agree that silently discarding flags isn’t ideal. The current filtering is meant as a stop‑gap to restore flang usability given the existing technical debt. A more principled approach would be to migrate cc-wrapper to a more generic compiler wrapper where each compiler explicitly declares which hardening flags it supports and which it doesn’t. If you think this approach makes sense, I’m prepared to submit a first PR to redesign the cc-wrapper structure and then a stacked PR adapting flang to it. Please note, however, that such a redesign would touch many parts of the toolchain and likely take considerable time to review and merge.
