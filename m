From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.hook: respect parallelism from nix
Date: Thu, 25 Sep 2025 15:57:30 +0000
Message-ID: <446063.rc2379634603@nixpkgs.nixlore.dev>
In-Reply-To: <446063.patch.9909b59a1033@nixpkgs.nixlore.dev>
References: <446063@nixpkgs.nixlore.dev> <446063.patch.9909b59a1033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446063#discussion_r2379634603
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -37,7 +55,16 @@ function zigCheckPhase {
> [...]
> +
> +    # Parallel building is enabled by default.
> +    if [ "${enableParallelInstalling-1}" ]; then
> +        buildCores="$NIX_BUILD_CORES"
> +    fi
> +
> +    local flagsArray=(
> +      "-j$buildCores"

Is `-j` actually used in the install phase? (I actually have no idea...Zig is weird)
