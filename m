From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: add `withImageSupport` guard to allow closure size reduction
Date: Mon, 06 Jul 2026 00:26:29 +0000
Message-ID: <538666.rc3525914573@nixpkgs.nixlore.dev>
In-Reply-To: <538666.rc3525824320@nixpkgs.nixlore.dev>
References: <538666@nixpkgs.nixlore.dev> <538666.rc3525824320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538666#discussion_r3525914573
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

The middle I'm favorable of is having an assertion guard against libdrm being pulled on an unsupported platform when `withImageSupport` is true which would open up the door for your other comment to be a 0 cost implementation
