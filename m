From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgtcalc: 0-unstable-2025-10-11 -> 0.1.0
Date: Wed, 11 Mar 2026 22:52:47 +0000
Message-ID: <498904.rc2921397715@nixpkgs.nixlore.dev>
In-Reply-To: <498904.patch.4481432462c9@nixpkgs.nixlore.dev>
References: <498904@nixpkgs.nixlore.dev> <498904.patch.4481432462c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498904#discussion_r2921397715
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
> @@ -13,7 +13,7 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "cgtcalc";
> -  version = "0-unstable-2025-10-11";
> +  version = "0.1.0";

This doesn't make sense to me.

Yes, https://github.com/mattjgalloway/cgtcalc/releases/tag/v0.1.0 is the only upstream tag, but it points to https://github.com/mattjgalloway/cgtcalc/commit/7085ab0d6e9073598c461bead6650b2e06d0eca9 which is a fair bit newer than the https://github.com/mattjgalloway/cgtcalc/commit/1cf63741ddc0a5070680cb1339ad0abff0b7d69b used below, and requires swift 6 so we can't use it.

diff https://github.com/mattjgalloway/cgtcalc/compare/1cf63741ddc0a5070680cb1339ad0abff0b7d69b..7085ab0d6e9073598c461bead6650b2e06d0eca9

I'm also not sure why r-ryantm sent this PR? Changing the version to a string that doesn't match the rev, but not changing the rev, is odd.

logs: https://nixpkgs-update-logs.nix-community.org/cgtcalc/2026-03-11.log

perhaps this is just what happens when

> No auto update branch exists

and upstream has no tags
