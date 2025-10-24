From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svp: 4.6.263 -> 4.7.305
Date: Fri, 24 Oct 2025 19:11:43 +0000
Message-ID: <455327.rc2461719672@nixpkgs.nixlore.dev>
In-Reply-To: <455327.patch.62f5b273a0b7@nixpkgs.nixlore.dev>
References: <455327@nixpkgs.nixlore.dev> <455327.patch.62f5b273a0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455327#discussion_r2461719672
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
> @@ -40,36 +34,27 @@ let
> [...]
>      vapoursynth
> -    xdg-utils
>      xorg.libX11
> +    systemdLibs
> +    openssl
>    ];
>  
>    svp-dist = stdenv.mkDerivation rec {

```suggestion
  svp-dist = stdenv.mkDerivation (finalAttrs: {
```
It would be best to use `finalAttrs` here instead of `rec`, and later on use `finalAttrs.version`, etc.
