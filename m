From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresprite: fix build with cmake 4
Date: Sun, 12 Oct 2025 21:05:45 +0000
Message-ID: <451388.rc2424899028@nixpkgs.nixlore.dev>
In-Reply-To: <451388.patch.a6c5e2fbfe72@nixpkgs.nixlore.dev>
References: <451388@nixpkgs.nixlore.dev> <451388.patch.a6c5e2fbfe72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451388#discussion_r2424899028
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

Patches referencing open PRs should be vendored, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches
