From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php: 8.3.35 -> 8.3.36, 8.4.26 -> 8.4.27, 8.5.11 -> 8.5.12
Date: Wed, 21 Oct 2026 14:06:55 +0000
Message-ID: <576853.rc4337836070@nixpkgs.nixlore.dev>
In-Reply-To: <576853.patch.81513f364091@nixpkgs.nixlore.dev>
References: <576853@nixpkgs.nixlore.dev> <576853.patch.81513f364091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576853#discussion_r4337836070
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -13,11 +13,12 @@ let
> [...]
>        phpSrc ? null,
> +      knownVulnerabilities ? [ ],
>      }:
>      let
>        base = callPackage ./generic.nix {
>          stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
> -        inherit version hash phpSrc;
> +        inherit version hash phpSrc knownVulnerabilities;

CI yells about formatting , `nixfmt pkgs/development/interpreters/php/default.nix` should fix it
