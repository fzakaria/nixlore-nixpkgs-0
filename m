From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: declare as unfree because of CKEditor premium features
Date: Tue, 18 Aug 2026 15:02:31 +0000
Message-ID: <553729.rc3805302176@nixpkgs.nixlore.dev>
In-Reply-To: <553729.rc3801454075@nixpkgs.nixlore.dev>
References: <553729@nixpkgs.nixlore.dev> <553729.rc3801454075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553729#discussion_r3805302176
X-GitHub-Login: eclairevoyant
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

In that case I'd personally rather hold off on this PR and just get the new version pushed once the release is completed.
