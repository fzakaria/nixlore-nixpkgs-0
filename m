From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: add patch to fix build on Darwin
Date: Tue, 19 May 2026 21:57:45 +0000
Message-ID: <522077.rc3269893710@nixpkgs.nixlore.dev>
In-Reply-To: <522077.patch.1e0281f6117f@nixpkgs.nixlore.dev>
References: <522077@nixpkgs.nixlore.dev> <522077.patch.1e0281f6117f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522077#discussion_r3269893710
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
>      # do not download doctest, use the system doctest instead
>      # originally from: https://sources.debian.org/data/main/f/foonathan-memory/0.7.3-2/debian/patches/0001-Use-system-doctest.patch
>      ./0001-Use-system-doctest.patch.patch
> +
> +    (fetchpatch2 {
> +      # https://github.com/foonathan/memory/pull/192
> +      name = "size-suffixes-cannot-have-a-space.patch";

knit: I'd probably mention it fixes the build under clang for darwin.
