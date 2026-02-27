From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix build with llvm 22 for several packages
Date: Fri, 27 Feb 2026 09:03:26 +0000
Message-ID: <494634.rc2863289750@nixpkgs.nixlore.dev>
In-Reply-To: <494634.patch.29d41a5e41ea@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev> <494634.patch.29d41a5e41ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634#discussion_r2863289750
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
> @@ -65,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ./set-install_rpath.patch
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";

Maybe use `-Dc_args=` in `mesonFlags` instead, as per https://github.com/NixOS/nixpkgs/issues/79303?
