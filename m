From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] audio-share: new module and package init a v0.3.4
Date: Mon, 06 Apr 2026 08:09:28 +0000
Message-ID: <506760.rc3038514482@nixpkgs.nixlore.dev>
In-Reply-To: <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev> <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760#discussion_r3038514482
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-share/package.nix b/pkgs/by-name/au/audio-share/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  autoPatchelfHook,
> +  pipewire,
> +}:
> +stdenv.mkDerivation rec {

please use the `finalAttrs` syntax instead of `rec`. `rec` is hard on static analysis. 
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
see [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md)
