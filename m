From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlbird: migrate to by-name, modernize derivation
Date: Sat, 21 Mar 2026 20:36:58 +0000
Message-ID: <494220.rc2970195624@nixpkgs.nixlore.dev>
In-Reply-To: <494220.patch.baf69af46e1d@nixpkgs.nixlore.dev>
References: <494220@nixpkgs.nixlore.dev> <494220.patch.baf69af46e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494220#discussion_r2970195624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlbird/package.nix b/pkgs/by-name/xm/xmlbird/package.nix
> @@ -1,21 +1,24 @@
> [...]
>    gobject-introspection,
>  }:
> +let
> +  stdenv = gccStdenv;
> +in
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
gccStdenv.mkDerivation (finalAttrs: {
```
