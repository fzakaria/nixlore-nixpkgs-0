From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shairport-sync: 5.5.2 -> 5.6, nqptp: 1.2.8 -> 1.2.9
Date: Thu, 15 Oct 2026 11:30:21 +0000
Message-ID: <574221.rc4282405335@nixpkgs.nixlore.dev>
In-Reply-To: <574221.patch.fbd0c4475cd4@nixpkgs.nixlore.dev>
References: <574221@nixpkgs.nixlore.dev> <574221.patch.fbd0c4475cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574221#discussion_r4282405335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
> @@ -106,13 +98,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
>    ++ optional (enableDbus || enableMpris) glib;
>  
>    postPatch = lib.optionalString enableSessionBus ''
> -    sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' dbus-service.c
> -    sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' mpris-service.c
> +    sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' dbus/dbus-service.c
> +    sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' dbus/mpris-service.c

We should use substituteInPlace here
