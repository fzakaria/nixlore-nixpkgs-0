From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libzdb: 3.4.1 -> 3.5.0, adopt; opendkim: mark insecure, adopt
Date: Mon, 16 Feb 2026 14:56:38 +0000
Message-ID: <489486.rc2812826830@nixpkgs.nixlore.dev>
In-Reply-To: <489486.patch.45d67bc48516@nixpkgs.nixlore.dev>
References: <489486@nixpkgs.nixlore.dev> <489486.patch.45d67bc48516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489486#discussion_r2812826830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -19,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "trusteddomainproject";
>      repo = "OpenDKIM";
> -    rev = "rel-opendkim-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
> -    sha256 = "0nx3in8sa6xna4vfacj8g60hfzk61jpj2ldag80xzxip9c3rd2pw";
> +    tag = "rel-opendkim-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";

```suggestion
    tag = "rel-opendkim-${lib.replaceStrings "." "-" finalAttrs.version}";
```
