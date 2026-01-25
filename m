From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Sun, 25 Jan 2026 00:51:56 +0000
Message-ID: <479390.rc2724743706@nixpkgs.nixlore.dev>
In-Reply-To: <479390.rc2704430974@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.rc2704430974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2724743706
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";

I can't speak for others, but I am hesitant to approve because upstream doesn't appear to offer a stable download URL. For example, if upstream were to release a new version tomorrow:

1. The download URL would not change, but the file at the URL would change.
2. This package would be broken on every platform because `src.hash` would no longer match the available file.
3. This package would remain broken indefinitely until the hash is manually updated.

Until upstream offers versioned downloads, my opinion is that this package would be a better in a [user repository](https://github.com/nix-community/NUR) than in nixpkgs proper.
