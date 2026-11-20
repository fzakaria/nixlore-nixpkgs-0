From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: fix build with gcc16
Date: Fri, 20 Nov 2026 16:35:36 +0000
Message-ID: <590625.rc4645024824@nixpkgs.nixlore.dev>
In-Reply-To: <590625.patch.c7ae5983d4d9@nixpkgs.nixlore.dev>
References: <590625@nixpkgs.nixlore.dev> <590625.patch.c7ae5983d4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590625#discussion_r4645024824
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goxel/package.nix b/pkgs/by-name/go/goxel/package.nix
> @@ -32,6 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
>      libpng
>    ];
>  
> +  # Drop blanket -Werror, which breaks on new GCC warnings (Arch builds with werror=n too)

Notably Arch doesn't use or edit the Makefile.
