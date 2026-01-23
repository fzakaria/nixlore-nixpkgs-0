From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Fri, 23 Jan 2026 11:13:59 +0000
Message-ID: <483019.rc2720785139@nixpkgs.nixlore.dev>
In-Reply-To: <483019.rc2720722528@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev> <483019.rc2720722528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2720785139
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -28,6 +29,14 @@ stdenv.mkDerivation rec {
>      leaveDotGit = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-buffer-overflow-runstats.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/RTimothyEdwards/magic/pull/485.patch";

Oops, my bad, the correct URL was: https://github.com/RTimothyEdwards/magic/commit/6a07bc172b4bdae8bc22f51905194cdd427912cc.patch
