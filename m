From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 04:16:45 +0000
Message-ID: <535399.rc3479100922@nixpkgs.nixlore.dev>
In-Reply-To: <535399.rc3478596703@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.rc3478596703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3479100922
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -222,8 +216,8 @@ buildNpmPackage rec {
>      (makeDesktopItem {
>        name = "bitwarden";
>        exec = "bitwarden %U";
> -      inherit icon;
> -      comment = description;
> +      icon = "bitwarden";
> +      comment = finalAttrs.meta.description;

I think it's not worth nitting here; we should probably do a treewide + set a policy if it's really that bad.
