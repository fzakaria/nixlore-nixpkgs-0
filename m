From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: add `withImageSupport` guard to allow closure size reduction
Date: Sun, 05 Jul 2026 23:31:49 +0000
Message-ID: <538666.rc3525824320@nixpkgs.nixlore.dev>
In-Reply-To: <538666.patch.33aea887d585@nixpkgs.nixlore.dev>
References: <538666@nixpkgs.nixlore.dev> <538666.patch.33aea887d585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538666#discussion_r3525824320
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
> @@ -39,7 +40,8 @@ buildGoModule (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform libdrm) [
> +  # playwright-drivers.browsers pulls down ~2GB+ for Webkit, Chrome, Firefox etc
> +  buildInputs = lib.optionals (withImageSupport && lib.meta.availableOn stdenv.hostPlatform libdrm) [

I'd rather we fail loudly if image support is requested but is unavailable.

Maybe it might make sense to default `withImageSupport` to `lib.meta.availableOn stdenv.hostPlatform libdrm` then.
