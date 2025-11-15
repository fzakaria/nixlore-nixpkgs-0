From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Sat, 15 Nov 2025 03:49:28 +0000
Message-ID: <458755.rc2529516611@nixpkgs.nixlore.dev>
In-Reply-To: <458755.patch.14ae8ab138cb@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.patch.14ae8ab138cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2529516611
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -11,45 +11,55 @@
> [...]
>      # Patch no-source library workaround that breaks on CMake > 3.11.
>      (fetchpatch {
>        url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0001-src-cpp-fix-cmake-3.11-build.patch";
> -      sha256 = "REsBnbe6vlrZ+iCcw43kR5wy2o6q10RM73xjW5kBsr4=";
> +      hash = "sha256-REsBnbe6vlrZ+iCcw43kR5wy2o6q10RM73xjW5kBsr4=";
> +    })
> +    # Fix cmake4 build: https://github.com/flann-lib/flann/pull/480
> +    (fetchpatch {

Do not fetch from unmerged source, add patch file instead. Also for all others
