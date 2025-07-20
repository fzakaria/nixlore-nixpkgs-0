From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sun, 20 Jul 2025 12:36:48 +0000
Message-ID: <426645.rc2217792875@nixpkgs.nixlore.dev>
In-Reply-To: <426645.patch.6de5573eb944@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev> <426645.patch.6de5573eb944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#discussion_r2217792875
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5108,37 +5108,41 @@ with pkgs;
> [...]
> -          # temporarily disabled due to breakage;
> -          # see https://github.com/NixOS/nixpkgs/pull/243249
> -          && !stdenv.targetPlatform.isWindows
> -          && !(stdenv.targetPlatform.useLLVM or false);
> +    if !config.allowAliases && stdenv.targetPlatform == stdenv.hostPlatform then
> +      # Don't throw without aliases to not break CI.
> +      null
> +    else

There is a problem with returning `null` here. `gccWithoutTargetLibc` is an input to `gccCrossLibcStdenv`. By returning `null` the build of the latter is not blocked anymore. This is why we get "1 rebuild" here - a "new" package `gccCrossLibcStdenv`. where `targetPlatform == hostPlatform`.

Ofc, this doesn't make sense to build...

The other packages in this PR are fine, in principle, but just by accident - because they are not dependencies of other attributes listed for CI.
