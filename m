From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: build with gtk3, fix homepage
Date: Thu, 30 Jul 2026 11:23:23 +0000
Message-ID: <545943.rc3682262544@nixpkgs.nixlore.dev>
In-Reply-To: <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
References: <545943@nixpkgs.nixlore.dev> <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545943#discussion_r3682262544
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  gtk2-x11,
> +  gtk3,

This should fix the compilation on Darwin:
```suggestion
  gtk3,
  gtk3-x11,
  gtk3' ? (if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3),
```
