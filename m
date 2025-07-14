From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xloadimage: fix patch application
Date: Mon, 14 Jul 2025 22:45:42 +0000
Message-ID: <425187.rc2205946385@nixpkgs.nixlore.dev>
In-Reply-To: <425187.patch.ac000d58a621@nixpkgs.nixlore.dev>
References: <425187@nixpkgs.nixlore.dev> <425187.patch.ac000d58a621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425187#discussion_r2205946385
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xloadimage/package.nix b/pkgs/by-name/xl/xloadimage/package.nix
> @@ -31,11 +32,46 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  patches = fetchurl {
> +  debian_patches = fetchzip {
>      url = "mirror://debian/pool/main/x/xloadimage/xloadimage_${version}-${deb_patch}.debian.tar.xz";
> -    sha256 = "17k518vrdrya5c9dqhpmm4g0h2vlkq1iy87sg2ngzygypbli1xvn";
> +    hash = "sha256-5FbkiYjI8ASUyi1DTFiAcJ9y2z1sEKrNNyKoqnca30I=";
>    };

Since this isn't used in the derivation, I'd prefer it to be in a `let` .. `in` block or in a `passthru`. What do you think?
