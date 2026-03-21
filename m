From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Sat, 21 Mar 2026 23:01:38 +0000
Message-ID: <495715.rc2970480268@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877340025@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877340025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2970480268
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
> @@ -18,15 +19,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ installFonts ];
>  
> +  passthru.updateScript = nix-update-script { };

> > For a trivial package like this, this does nothing.
> 
> This actually isn’t always true! We [recommend having an explicit `updateScript`, even if it’s just `nix-update-script`](https://github.com/NixOS/nixpkgs/tree/master/pkgs?rgh-link-date=2026-03-21T03%3A02%3A48Z#automatic-package-updates), especially because it pulls from sources other than Repology (unlike nixpkgs-update).

Thanks for the info! That last sentence in the `![Note]` is not accurate IMO, so I opened this:

- https://github.com/NixOS/nixpkgs/pull/502056
