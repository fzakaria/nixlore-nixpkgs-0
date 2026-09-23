From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Wed, 23 Sep 2026 12:52:29 +0000
Message-ID: <522724.rc4082612373@nixpkgs.nixlore.dev>
In-Reply-To: <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r4082612373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -1,30 +1,29 @@
> [...]
> -stdenvNoCC.mkDerivation {
> -  inherit pname version;
>  
> -  src = appimageTools.wrapType2 { inherit pname version src; };
> +  src = appimageTools.extract {
> +    inherit (finalAttrs) pname version;
> +    src = fetchurl {
> +      url = "https://ir.ozone.ru/s3/chatzone-clients/ci/5.7.0/1258/chatzone-desktop-linux-5.7.0.AppImage";

We should at least substitute the version
