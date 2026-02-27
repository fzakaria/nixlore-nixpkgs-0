From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: remove `noto-sans` font workaround
Date: Fri, 27 Feb 2026 15:54:24 +0000
Message-ID: <494721.rc2865010042@nixpkgs.nixlore.dev>
In-Reply-To: <494721.patch.b097075bf24c@nixpkgs.nixlore.dev>
References: <494721@nixpkgs.nixlore.dev> <494721.patch.b097075bf24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494721#discussion_r2865010042
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -209,7 +200,12 @@ let
> [...]
>        noto-fonts-lgc-plus
> -      (if variant == "fresh" then noto-fonts else (notoSubset [ "Arabic" ]))
> +      (
> +        if variant == "fresh" then
> +          noto-fonts
> +        else
> +          (noto-fonts.override { variants = [ "Noto Sans Arabic" ]; })
> +      )

This seems to be a workaround for some old bug in tests. I've checked that `-still` variant builds fine without the override.
```suggestion
      noto-fonts
```
