From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: fix build on darwin
Date: Mon, 11 May 2026 13:46:52 +0000
Message-ID: <519030.rc3219391132@nixpkgs.nixlore.dev>
In-Reply-To: <519030.rc3219380533@nixpkgs.nixlore.dev>
References: <519030@nixpkgs.nixlore.dev> <519030.rc3219380533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519030#discussion_r3219391132
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -22,6 +24,13 @@ telegram-desktop.override {
>          fetchSubmodules = true;
>        };
>  
> +      patches =
> +        (previousAttrs.patches or [ ])
> +        ++ (lib.optional stdenvNoCC.hostPlatform.isDarwin (fetchpatch2 {

We could, but it will just cause a rebuild for nothing as this patch only touches darwin-specific code.
