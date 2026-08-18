From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: declare as unfree because of CKEditor premium features
Date: Tue, 18 Aug 2026 21:54:10 +0000
Message-ID: <553729.rc3808207107@nixpkgs.nixlore.dev>
In-Reply-To: <553729.rc3801454075@nixpkgs.nixlore.dev>
References: <553729@nixpkgs.nixlore.dev> <553729.rc3801454075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553729#discussion_r3808207107
X-GitHub-Login: Zocker1999NET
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

IMO it would be more correct to push this now without adding a `versionOlder` statement, because then when the update is released, just removing the unfree again is not a lot of work & can happen in the same PR (for which you will receive a notification as a maintainer).
But I can live with it when the next version is released this week.
