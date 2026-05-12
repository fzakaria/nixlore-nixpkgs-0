From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bump JDK packages
Date: Tue, 12 May 2026 08:39:30 +0000
Message-ID: <519192.rc3224935074@nixpkgs.nixlore.dev>
In-Reply-To: <519192.rc3224837977@nixpkgs.nixlore.dev>
References: <519192@nixpkgs.nixlore.dev> <519192.rc3224837977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519192#discussion_r3224935074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -125,9 +125,9 @@ let
>        mv * $out
>      ''
>      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      mkdir -p $out/Library/Java/JavaVirtualMachines
>        bundle=$out/Library/Java/JavaVirtualMachines/zulu-${lib.versions.major version}.jdk
> -      mv $out/zulu-${lib.versions.major version}.jdk $bundle
> +      mkdir -p $bundle
> +      mv $out/Contents $bundle

Really?  This part is guarded `stdenv.hostPlatform.isDarwin` but you only marked linux in the checklist.
