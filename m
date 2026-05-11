From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: fix build on darwin
Date: Mon, 11 May 2026 13:45:15 +0000
Message-ID: <519030.rc3219380533@nixpkgs.nixlore.dev>
In-Reply-To: <519030.patch.f124d8254fed@nixpkgs.nixlore.dev>
References: <519030@nixpkgs.nixlore.dev> <519030.patch.f124d8254fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519030#discussion_r3219380533
X-GitHub-Login: wegank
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

How about applying the patch unconditionally?
