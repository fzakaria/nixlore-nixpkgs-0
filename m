From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: add `withImageSupport` guard to allow closure size reduction
Date: Mon, 06 Jul 2026 00:09:34 +0000
Message-ID: <538666.rc3525883322@nixpkgs.nixlore.dev>
In-Reply-To: <538666.rc3525824320@nixpkgs.nixlore.dev>
References: <538666@nixpkgs.nixlore.dev> <538666.rc3525824320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538666#discussion_r3525883322
X-GitHub-Login: kashw2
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

This makes sense however requires two mechanisms. One that changes `withImageSupport` to default to `lib.meta.xxx` and another to throw if `lib.meta.availableOn x` fails due to the ability to override it to a boolean value and disregard the default.
