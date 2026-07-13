From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 17:22:29 +0000
Message-ID: <541027.rc3572726363@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3572077547@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3572077547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3572726363
X-GitHub-Login: jaredmontoya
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

Sure, the package evaluates as it is now but if it was `((stdenv.hostPlatform.isDarwin))` and I changed it to `(stdenv.hostPlatform.isDarwin)` would you object? From my point of view the way it is right now is unnecessary.
