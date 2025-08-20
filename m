From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 2.8.0 -> 2.8.1
Date: Wed, 20 Aug 2025 13:25:02 +0000
Message-ID: <434959.rc2288166423@nixpkgs.nixlore.dev>
In-Reply-To: <434959.patch.a4096c1f9e4e@nixpkgs.nixlore.dev>
References: <434959@nixpkgs.nixlore.dev> <434959.patch.a4096c1f9e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434959#discussion_r2288166423
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -36,8 +36,10 @@ stdenv.mkDerivation rec {
>    separateDebugInfo = true;
>  
>    src = fetchurl {
> -    url = "mirror://kernel/linux/utils/cryptsetup/v${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    hash = "sha256-zJ4tN8JahxzqN1ILKNUyIHsMFnD7EPxU1oBx9j9SQ6I=";
> +    url =
> +      "mirror://kernel/linux/utils/cryptsetup/v${lib.versions.majorMinor finalAttrs.version}/"
> +      + "${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

[`${pname}` should normally not be used in place of the package's name](https://github.com/NixOS/nixpkgs/issues/277994), we should simply hardcode `"cryptsetup"` here.
