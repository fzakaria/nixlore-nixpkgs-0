From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_10.vmr: fix build on bash 5.3
Date: Tue, 05 Aug 2025 14:32:50 +0000
Message-ID: <431056.rc2254548579@nixpkgs.nixlore.dev>
In-Reply-To: <431056.patch.f97109a469fd@nixpkgs.nixlore.dev>
References: <431056@nixpkgs.nixlore.dev> <431056.patch.f97109a469fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431056#discussion_r2254548579
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -230,15 +230,15 @@ stdenv.mkDerivation rec {
>        substituteInPlace \
>          src/runtime/src/coreclr/ilasm/CMakeLists.txt \
>          --replace-fail 'set_source_files_properties( prebuilt/asmparse.cpp PROPERTIES COMPILE_FLAGS "-O0" )' ""
> +    ''
> +    + lib.optionalString (lib.versionOlder version "10") ''

The untidy whitespace is to keep the derivations the same for the earlier versions.
