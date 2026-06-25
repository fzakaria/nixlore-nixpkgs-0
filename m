From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Thu, 25 Jun 2026 10:13:46 +0000
Message-ID: <503377.rc3473581961@nixpkgs.nixlore.dev>
In-Reply-To: <503377.rc3473549481@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.rc3473549481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3473581961
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -103,6 +103,11 @@ stdenv.mkDerivation (finalAttrs: {
>      export XDG_CACHE_HOME=$(mktemp -d)
>    '';
>  
> +  # Thumbnailer files are provided by glycin-thumbnailer
> +  postInstall = ''
> +    rm -r $out/share/thumbnailers

glycin-thumbnailer is already not compiled due to `(lib.mesonBool "glycin-thumbnailer" false)` but the `.thumbnailer` files (small static files) are installed anyway because they're part of `glycin-loaders` for whatever reason.

See also the PR description:

> The necessary `.thumbnailer` files are currently installed by the glycin-loaders component, but it's not clear to me why upstream made that choice. These `.thumbnailer` files require the thumbnailer executable they reference to exist, but this excutable is not installed if the Meson flag `glycin-thumbnailer` is set to `false`, which is currently the case. Therefore, the `.thumbnailer` files installed by glycin-loaders are currently not functional.
