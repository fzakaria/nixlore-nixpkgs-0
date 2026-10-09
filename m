From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Fri, 09 Oct 2026 14:17:43 +0000
Message-ID: <568738.rc4231092751@nixpkgs.nixlore.dev>
In-Reply-To: <568738.rc4230892860@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.rc4230892860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4231092751
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -143,98 +171,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ++ lib.optionals (featureVersion == "11") [
> -    ./11/patches/fix-oopdesc-ptr-alignment-ub.patch
> -  ];
> +  patches =
> +    patchesForVersion
> +    ++ lib.optionals (!headless && enableGtk) [
> +      (
> +        if atLeast17 then ./17/patches/swing-use-gtk-jdk13.patch else ./11/patches/swing-use-gtk-jdk10.patch

Because of the enableGtk/headless flags, which I chose not to include in the patch logic since I felt it would add a lot of additional weight to the logic.
