From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Fri, 03 Jul 2026 13:12:48 +0000
Message-ID: <528151.rc3520065832@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#discussion_r3520065832
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/ktactilefeedback/default.nix b/pkgs/kde/third-party/ktactilefeedback/default.nix
> @@ -27,22 +27,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # Library
>    dontWrapQtApps = true;
>  
> -  cmakeFlags = [
> +  extraCmakeFlags = [
>      # Need to run these post-install, so QML import path exists
> -    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)

Nit: no reason to remove the fixed-point recursive reference here.
