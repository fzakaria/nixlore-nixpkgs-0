From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attr: migrate to by-name & add darwin support
Date: Wed, 21 Jan 2026 11:05:47 +0000
Message-ID: <480409.rc2712074809@nixpkgs.nixlore.dev>
In-Reply-To: <480409.rc2711641406@nixpkgs.nixlore.dev>
References: <480409@nixpkgs.nixlore.dev> <480409.rc2711641406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480409#discussion_r2712074809
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attr/package.nix b/pkgs/by-name/at/attr/package.nix
> @@ -27,9 +28,19 @@ stdenv.mkDerivation rec {
> [...]
> +    gettext
> +  ];
>  
> -  patches = [ ./musl.patch ];
> +  patches = [
> +    ./musl.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

`darwin-xattr.patch` is written to maintain compatibility with Linux but the other two are darwin only.

The idea is to perhaps avoid Linux rebuilds.  I also with to say that this is technically a port and I don't expect it to be merged as is.
