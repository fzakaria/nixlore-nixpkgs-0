From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Thu, 16 Jul 2026 12:21:13 +0000
Message-ID: <541027.rc3595336048@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3572077547@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3572077547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3595336048
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -88,7 +95,7 @@ buildGoModule (finalAttrs: {
>  
>    checkFlags =
>      let
> -      skippedTests = lib.optionals (stdenv.hostPlatform.isDarwin) [
> +      skippedTests = lib.optionals stdenv.hostPlatform.isDarwin [

you're right, this one should stay changed
