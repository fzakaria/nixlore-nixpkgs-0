From: "fullmetalsheep" <fullmetalsheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix darwin build
Date: Mon, 03 Aug 2026 12:18:25 +0000
Message-ID: <548661.rc3703787581@nixpkgs.nixlore.dev>
In-Reply-To: <548661.rc3703088958@nixpkgs.nixlore.dev>
References: <548661@nixpkgs.nixlore.dev> <548661.rc3703088958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548661#discussion_r3703787581
X-GitHub-Login: fullmetalsheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
> @@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
>      curl
>      libxml2
>      gd
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    gettext # prevents darwin builds from breaking

Fair, removed. Thanks!
