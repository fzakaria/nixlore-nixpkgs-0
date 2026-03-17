From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.llhttp: fix building static archives
Date: Tue, 17 Mar 2026 14:45:01 +0000
Message-ID: <500733.rc2947305426@nixpkgs.nixlore.dev>
In-Reply-To: <500733.rc2947252117@nixpkgs.nixlore.dev>
References: <500733@nixpkgs.nixlore.dev> <500733.rc2947252117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500733#discussion_r2947305426
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
> @@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> -    (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
> +    (lib.cmakeBool "LLHTTP_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +    (lib.cmakeBool "LLHTTP_BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)

I'd prefer not to. Adding build flavor toggles to package functions should have a strong reason, and this isn't one.
