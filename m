From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: use lib.meta.availableOn instead of meta.available
Date: Thu, 18 Jun 2026 00:10:05 +0000
Message-ID: <532455.rc3432200529@nixpkgs.nixlore.dev>
In-Reply-To: <532455.rc3431989505@nixpkgs.nixlore.dev>
References: <532455@nixpkgs.nixlore.dev> <532455.rc3431989505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532455#discussion_r3432200529
X-GitHub-Login: kashw2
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

Playwright browsers is required for image output, see https://github.com/NixOS/nixpkgs/issues/459954
