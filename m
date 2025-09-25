From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.hook: respect parallelism from nix
Date: Thu, 25 Sep 2025 15:58:33 +0000
Message-ID: <446063.rc2379637567@nixpkgs.nixlore.dev>
In-Reply-To: <446063.rc2379634603@nixpkgs.nixlore.dev>
References: <446063@nixpkgs.nixlore.dev> <446063.rc2379634603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446063#discussion_r2379637567
X-GitHub-Login: RossComputerGuy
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

Yes because it's just another `std.Build.Step` but that's pre-defined. In fact, `install` is actually the default phase.
