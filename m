From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flint, ntl: Fix pkgsStatic builds, clean-up derivations
Date: Fri, 26 Sep 2025 21:33:19 +0000
Message-ID: <445050.rc2383536893@nixpkgs.nixlore.dev>
In-Reply-To: <445050.patch.2088c727470a@nixpkgs.nixlore.dev>
References: <445050@nixpkgs.nixlore.dev> <445050.patch.2088c727470a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445050#discussion_r2383536893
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

Looks like the file may change after rebase. Maybe we should put the patch in Nixpkgs?
