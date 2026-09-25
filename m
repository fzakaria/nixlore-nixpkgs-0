From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Fri, 25 Sep 2026 22:34:20 +0000
Message-ID: <564606.rc4109159997@nixpkgs.nixlore.dev>
In-Reply-To: <564606.patch.14f433c5825b@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev> <564606.patch.14f433c5825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#discussion_r4109159997
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -81,6 +84,15 @@ stdenv.mkDerivation {
> [...]
>  
> +  depsBuildBuild = [
> +    pkgsBuildHost.llvmPackages_20.stdenv.cc
> +    zlib
> +    _icu
> +    openssl
> +    krb5
> +    lttng-ust_2_12

`lttng-ust_2_12` only supports Linux, so adding it unconditionally breaks native Darwin evaluation. Keep this dependency conditional on the build platform being Linux.
