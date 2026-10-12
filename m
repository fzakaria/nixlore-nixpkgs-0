From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Mon, 12 Oct 2026 08:21:57 +0000
Message-ID: <568738.rc4245967148@nixpkgs.nixlore.dev>
In-Reply-To: <568738.rc4230892860@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.rc4230892860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4245967148
X-GitHub-Login: Infinidoge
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

If this was turned into a more generic patching system that both LLVM and Java could collectively use, I think additional "flag" conditions would be nice to have, but for something like this pulling it outside makes the most sense.
