From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ploticus: fix build by using C17
Date: Tue, 05 May 2026 16:10:49 +0000
Message-ID: <516789.rc3189924509@nixpkgs.nixlore.dev>
In-Reply-To: <516789.patch.ea585e428527@nixpkgs.nixlore.dev>
References: <516789@nixpkgs.nixlore.dev> <516789.patch.ea585e428527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516789#discussion_r3189924509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/ploticus/package.nix b/pkgs/by-name/pl/ploticus/package.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ./fix-zlib-file-type.patch
>    ];
>  
> +  # GCC 15 uses C23, which fails with the following error
> +  # plg.h:283:8: error: conflicting types for 'atof'; have 'double(void)'
> +  #   283 | double atof(), sqrt(), log();
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu17";

Not sure if this would be an easy fix and we also have already some patches.
