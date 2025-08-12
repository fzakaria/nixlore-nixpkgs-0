From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-id: 1.6.4 -> 1.7.0
Date: Tue, 12 Aug 2025 18:03:39 +0000
Message-ID: <432938.rc2270715467@nixpkgs.nixlore.dev>
In-Reply-To: <432938.patch.da3f8098eeb9@nixpkgs.nixlore.dev>
References: <432938@nixpkgs.nixlore.dev> <432938.patch.da3f8098eeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432938#discussion_r2270715467
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -36,22 +38,35 @@ buildGoModule (finalAttrs: {
>      mv $out/bin/cmd $out/bin/pocket-id
>    '';
>  
> -  frontend = buildNpmPackage {
> +  frontend = stdenv.mkDerivation {

Nit:
```suggestion
  frontend = stdenvNoCC.mkDerivation {
```
