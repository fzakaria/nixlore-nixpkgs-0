From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Fri, 09 Oct 2026 13:57:22 +0000
Message-ID: <568738.rc4230899732@nixpkgs.nixlore.dev>
In-Reply-To: <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4230899732
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -143,98 +171,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (
> -      if atLeast17 then ./17/patches/swing-use-gtk-jdk13.patch else ./11/patches/swing-use-gtk-jdk10.patch
> -    )
> -  ]
> -  ++ lib.optionals (featureVersion == "11") [
> -    ./11/patches/fix-oopdesc-ptr-alignment-ub.patch
> -  ];
> +  patches =

⭕ same here: move this into `patches.nix` so all the logic about collecting patches in contained there if possible.
