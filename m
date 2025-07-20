From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sun, 20 Jul 2025 13:36:32 +0000
Message-ID: <426645.rc2217812194@nixpkgs.nixlore.dev>
In-Reply-To: <426645.rc2217792875@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev> <426645.rc2217792875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#discussion_r2217812194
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

I changed this case to start overriding `meta.badPlatforms` for `gccWithoutTargetLibc`. This is not super-nice, because we're losing the better stack-trace of the assert, but I don't see a better way. `meta.problems` would help here, too, being able to provide a better message about it...

I also tried to just do the same `null` handling for `gccCrossLibcStdenv` - but this just makes the problem worse, because then *this* is passed around as `null` and causes further eval and build failures.
