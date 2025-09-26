From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: fix build on darwin, remove libiconv
Date: Fri, 26 Sep 2025 02:28:07 +0000
Message-ID: <446118.rc2380702754@nixpkgs.nixlore.dev>
In-Reply-To: <446118.patch.26ad5d127747@nixpkgs.nixlore.dev>
References: <446118@nixpkgs.nixlore.dev> <446118.patch.26ad5d127747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446118#discussion_r2380702754
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afflib/package.nix b/pkgs/by-name/af/afflib/package.nix
> @@ -31,8 +32,11 @@ stdenv.mkDerivation rec {
> [...]
>      python3
>    ]
> -  ++ lib.optionals (with stdenv; isLinux || isDarwin) [ fuse3 ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ fuse3 ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    fuse
> +    libiconv

I think you can drop the libiconv dependency. It doesn't appear to be linked by libafflib.dylib.
