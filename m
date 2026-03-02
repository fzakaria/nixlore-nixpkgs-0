From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 02 Mar 2026 08:27:22 +0000
Message-ID: <452306.rc2871123136@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2858474267@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2858474267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2871123136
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

> I'm not a fan of this approach. Even if a user explicitly passes these options, they'll be silently ignored rather than generating an error. We need to not try to use them in the first place, modifying cc-wrapper rather than hacking around it like this.

I agree that silently dropping flags is bad

The problem with cc-wrapper right now is its hardcoded design. To do this right, we'd need to refactor it so all compilers (including GCC, Android compilers, etc.) expose their supported hardening flags to the wrapper for central filtering. I started looking into this, but the scope quickly blew up and touches every C compiler.

I really don't want to mix a cross-toolchain refactor into this PR. How about we merge this working version first, and I open a separate PR to handle the cc-wrapper refactor properly? ~~I could add a warning so dropped flags aren't silent.~~ (nvm I can't really tell if the args are provided by user or cc-wrapper here)
