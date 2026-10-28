From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Wed, 28 Oct 2026 13:34:43 +0000
Message-ID: <500152.rc4401211499@nixpkgs.nixlore.dev>
In-Reply-To: <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r4401211499
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "5.0.3";
> +
> +  src = fetchurl {
> +    url = "https://tools.mapillary.com/uploader/download/mapillary-uploader-${version}.AppImage";
> +    hash = "sha256-hpWdfeuhYylO+SFD3BsKI0s/xtObCDd5OcuJ6i/aEuI=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {

You need to migrate to `appimageTools.extract`, this function is deprecated.
