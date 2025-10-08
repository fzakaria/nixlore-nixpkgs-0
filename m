From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8..10}.vmr: fix darwin build
Date: Wed, 08 Oct 2025 16:51:24 +0000
Message-ID: <449614.rc2414474956@nixpkgs.nixlore.dev>
In-Reply-To: <449614.patch.1d94a6585770@nixpkgs.nixlore.dev>
References: <449614@nixpkgs.nixlore.dev> <449614.patch.1d94a6585770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449614#discussion_r2414474956
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -38,8 +38,7 @@
>  let
>    llvmPackages = llvmPackages_20;
>  
> -  stdenv =
> -    if llvmPackages.stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else llvmPackages.stdenv;
> +  stdenv = llvmPackages.stdenv;

`swiftPackages.stdenv` used to be necessary to compile the swift bits, but it's not needed any more.

This broke because the default changed to llvm 21, which has some problems (https://github.com/dotnet/runtime/issues/119706) building dotnet.
