From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: declare as unfree because of CKEditor premium features
Date: Tue, 18 Aug 2026 06:06:45 +0000
Message-ID: <553729.rc3801454075@nixpkgs.nixlore.dev>
In-Reply-To: <553729.patch.20c551b8e606@nixpkgs.nixlore.dev>
References: <553729@nixpkgs.nixlore.dev> <553729.patch.20c551b8e606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553729#discussion_r3801454075
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
> @@ -41,7 +41,10 @@ let
>    meta = {
>      description = "Hierarchical note taking application with focus on building large personal knowledge bases";
>      homepage = "https://triliumnotes.org/";
> -    license = lib.licenses.agpl3Plus;
> +    license = with lib.licenses; [
> +      agpl3Plus # trilium code
> +      unfree # ckeditor5-premium-features dependency, which is part of the prebuilt binary

We must make sure the `unfree` license will not get triggered for the new major version which already strips the premium plugins with our own home-made implementations that have nothing to do with the premium plugins.

e.g. `versionOlder "0.105.0"`
