From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argtable: 3.2.2 -> 3.3.1
Date: Thu, 09 Oct 2025 12:32:36 +0000
Message-ID: <450094.rc2416639724@nixpkgs.nixlore.dev>
In-Reply-To: <450094.patch.0128d0c84321@nixpkgs.nixlore.dev>
References: <450094@nixpkgs.nixlore.dev> <450094.patch.0128d0c84321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450094#discussion_r2416639724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argtable/package.nix b/pkgs/by-name/ar/argtable/package.nix
> @@ -25,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      patchShebangs tools/build
> +
> +    substituteInPlace pkgconfig.pc.in \
> +      --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@" \
> +      --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@"

Would be nice to upstream this
