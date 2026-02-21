From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile.tests: fix the eval
Date: Sat, 21 Feb 2026 01:50:44 +0000
Message-ID: <492601.rc2835679899@nixpkgs.nixlore.dev>
In-Reply-To: <492601.patch.e9b71a479c92@nixpkgs.nixlore.dev>
References: <492601@nixpkgs.nixlore.dev> <492601.patch.e9b71a479c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492601#discussion_r2835679899
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
>              poppler-utils
>              finalAttrs.finalPackage
>            ];
> -          inherit (finalAttrs) FONTCONFIG_FILE;
> +          inherit (finalAttrs.env) FONTCONFIG_FILE;

`FONTCONFIG_FILE` should be under `env`.


```suggestion
          env.FONTCONFIG_FILE = finalAttrs.env.FONTCONFIG_FILE;
```
