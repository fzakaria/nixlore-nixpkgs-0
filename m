From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: use lib.meta.availableOn instead of meta.available
Date: Wed, 17 Jun 2026 23:09:12 +0000
Message-ID: <532455.rc3431989505@nixpkgs.nixlore.dev>
In-Reply-To: <532455.patch.9fab80f91ec9@nixpkgs.nixlore.dev>
References: <532455@nixpkgs.nixlore.dev> <532455.patch.9fab80f91ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532455#discussion_r3431989505
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
> @@ -38,7 +39,7 @@ buildGoModule (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  buildInputs = lib.optionals libdrm.meta.available [
> +  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform libdrm) [

FWIW, it would be nice to be able to exclude playwright even on supported platforms, because it is quite large. (I assume d2 can work without it, right?)
