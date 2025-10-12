From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresprite: fix build with cmake 4
Date: Sun, 12 Oct 2025 21:37:27 +0000
Message-ID: <451388.rc2424921905@nixpkgs.nixlore.dev>
In-Reply-To: <451388.rc2424899028@nixpkgs.nixlore.dev>
References: <451388@nixpkgs.nixlore.dev> <451388.rc2424899028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451388#discussion_r2424921905
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
> @@ -38,7 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>      hash = "sha256-jXjrA859hR46Cp5qi6Z1C+hLWCUR7yGlASOGlTveeW8=";
>    };
> -
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/LibreSprite/LibreSprite/commit/dfaf4d83369f3f978d9dae838cf5ff16178f4ff6.diff";

See the paragraph above the *Vendoring patches* heading:

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.
