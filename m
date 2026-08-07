From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rPackages: strip dynamic libraries"
Date: Fri, 07 Aug 2026 07:58:01 +0000
Message-ID: <549997.rc3734303682@nixpkgs.nixlore.dev>
In-Reply-To: <549997.patch.0c0b2a47c2ed@nixpkgs.nixlore.dev>
References: <549997@nixpkgs.nixlore.dev> <549997.patch.0c0b2a47c2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549997#discussion_r3734303682
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -16,12 +17,6 @@
>  
>  stdenv.mkDerivation (
>    {
> -    __structuredAttrs = true;
> -    outputChecks.out.disallowedReferences = [
> -      stdenv.cc
> -      stdenv.cc.cc
> -    ];

Wouldn't it make more sense to remove just those lines? The rest doesn't seem problematic
