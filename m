From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] anytype: add custom update script
Date: Mon, 08 Sep 2025 22:41:55 +0000
Message-ID: <441095.rc2331534435@nixpkgs.nixlore.dev>
In-Reply-To: <441095.rc2330113552@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev> <441095.rc2330113552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095#discussion_r2331534435
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -62,7 +58,7 @@ buildNpmPackage {
>      cp -r ${anytype-heart}/lib dist/
>      cp -r ${anytype-heart}/bin/anytypeHelper dist/
>  
> -    for lang in ${locales}/locales/*; do
> +    for lang in $locales/locales/*; do

Oh, I moved `locales` from the let binding into the derivation. Mainly so that it can accessed by the update script, but also so it can be overridden with `overrideAttrs`.

`$locales` just references the environment variable implicitly created by the derivation attr. I could use `${finalAttrs.locales}` instead, it would be more explicit.
