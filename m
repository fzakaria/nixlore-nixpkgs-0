From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.9.0 -> 24.10.0
Date: Fri, 10 Oct 2025 18:02:25 +0000
Message-ID: <450638.rc2421511628@nixpkgs.nixlore.dev>
In-Reply-To: <450638.rc2421401064@nixpkgs.nixlore.dev>
References: <450638@nixpkgs.nixlore.dev> <450638.rc2421401064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450638#discussion_r2421511628
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
> @@ -17,14 +17,16 @@ let
>  
>    gypPatches =
>      if stdenv.buildPlatform.isDarwin then
> -      callPackage ./gyp-patches.nix { patch_tools = false; }
> +      [
> +        ./gyp-patches-set-fallback-value-for-CLT-darwin.patch

From https://github.com/NixOS/nixpkgs/blob/fb5cf53218b987f2703a5bbc292a030c0fe33443/pkgs/development/web/nodejs/gyp-patches.nix#L28
