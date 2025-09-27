From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flint, ntl: Fix pkgsStatic builds, clean-up derivations
Date: Sat, 27 Sep 2025 22:20:05 +0000
Message-ID: <445050.rc2384365313@nixpkgs.nixlore.dev>
In-Reply-To: <445050.rc2383536893@nixpkgs.nixlore.dev>
References: <445050@nixpkgs.nixlore.dev> <445050.rc2383536893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445050#discussion_r2384365313
X-GitHub-Login: RossSmyth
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

I'm unsure what you mean. It does not seem to require a rebase. I can vendor it anyways but I'm unsure why.
