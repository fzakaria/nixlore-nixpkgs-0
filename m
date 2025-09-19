From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] cmake: drop `fixCmakeFiles` hook
Date: Fri, 19 Sep 2025 23:56:11 +0000
Message-ID: <442167.rc2364861623@nixpkgs.nixlore.dev>
In-Reply-To: <442167.patch.8d564f1ae4f2@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev> <442167.patch.8d564f1ae4f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167#discussion_r2364861623
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -60,24 +61,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
> -  # On platforms where ps is not part of stdenv, patch the invocation of ps to use an absolute path.
> -  ++ lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) (
> -    replaceVars ./darwin-bsd-ps-abspath.patch {
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [
> +    (replaceVars ./darwin-bsd-binary-paths.patch {
> +      # `ps(1)` is theoretically used on Linux too, but only when
> +      # `/proc` is inaccessible, so we can skip the dependency.

Yeah, that makes sense.
