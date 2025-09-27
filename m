From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flint, ntl: Fix pkgsStatic builds, clean-up derivations
Date: Sat, 27 Sep 2025 22:31:46 +0000
Message-ID: <445050.rc2384369038@nixpkgs.nixlore.dev>
In-Reply-To: <445050.rc2383536893@nixpkgs.nixlore.dev>
References: <445050@nixpkgs.nixlore.dev> <445050.rc2383536893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445050#discussion_r2384369038
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flint/package.nix b/pkgs/by-name/fl/flint/package.nix
> @@ -2,34 +2,46 @@
> [...]
> +    url = "https://flintlib.org/download/flint-${finalAttrs.version}.tar.gz";
>      hash = "sha256-ZNcOUTB2z6lx4EELWMHaXTURKRPppWtE4saBtFnT6vs=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-checkPhase-linker-errors";
> +      url = "https://patch-diff.githubusercontent.com/raw/flintlib/flint/pull/2411.patch";

I mean, if we merge this PR as is, it will be virtually impossible for you to update flintlib/flint#2411 in any non-trivial way (which, of course, I hope won't be unnecessary) without causing a hash mismatch in Nixpkgs.

As flintlib/flint#2411 hasn't been merged upstream yet, it seems preferable to have either a more stable link or the patch vendored.
