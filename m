From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtasn1: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 12 Aug 2026 19:56:16 +0000
Message-ID: <551847.rc3769870772@nixpkgs.nixlore.dev>
In-Reply-To: <551847.rc3768963170@nixpkgs.nixlore.dev>
References: <551847@nixpkgs.nixlore.dev> <551847.rc3768963170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551847#discussion_r3769870772
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtasn1/package.nix b/pkgs/by-name/li/libtasn1/package.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>    ];
>  
> +  strictDeps = true;
> +
>    doCheck = true;
>    preCheck =
>      if stdenv.hostPlatform.isDarwin then "export DYLD_LIBRARY_PATH=`pwd`/lib/.libs" else null;

Might as well do `` `pwd` `` -> `$(pwd)` as well to modernize?
