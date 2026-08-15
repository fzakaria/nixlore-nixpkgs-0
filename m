From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unzip: enable strictDeps, enable structuredAttrs, modernize
Date: Sat, 15 Aug 2026 11:47:10 +0000
Message-ID: <551972.rc3789295667@nixpkgs.nixlore.dev>
In-Reply-To: <551972.rc3787020883@nixpkgs.nixlore.dev>
References: <551972@nixpkgs.nixlore.dev> <551972.rc3787020883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551972#discussion_r3789295667
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
> @@ -7,12 +7,14 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "unzip";
>    version = "6.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/infozip/unzip${lib.replaceStrings [ "." ] [ "" ] version}.tar.gz";
> +    url = "mirror://sourceforge/infozip/unzip${
> +      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version

Done
