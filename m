From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neverball: add support for darwin
Date: Mon, 05 Jan 2026 15:52:21 +0000
Message-ID: <475399.rc2661967889@nixpkgs.nixlore.dev>
In-Reply-To: <475399.patch.2ce53c31d230@nixpkgs.nixlore.dev>
References: <475399@nixpkgs.nixlore.dev> <475399.patch.2ce53c31d230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475399#discussion_r2661967889
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
> @@ -31,24 +33,44 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
>      sed -i -e 's@\./data@'$out/share/neverball/data@ share/base_config.h Makefile
>      sed -i -e 's@\./locale@'$out/share/neverball/locale@ share/base_config.h Makefile
> -    sed -i -e 's@-lvorbisfile@-lvorbisfile -lX11 -lgcc_s@' Makefile
> +    sed -i -e 's@-lvorbisfile@-lvorbisfile${
> +      lib.optionalString (!stdenv.hostPlatform.isDarwin) " -lX11"
> +      + lib.optionalString stdenv.cc.isGNU " -lgcc_s"
> +    }@' Makefile

Technically if these are both false (which they usually would be on Darwin/macOS), that entire `sed` can come out since it doesn't do anything. Worth removing in that case?
