From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: drop obsolete async_posix.h musl patch
Date: Wed, 02 Dec 2026 01:14:35 +0000
Message-ID: <593934.rc4763380397@nixpkgs.nixlore.dev>
In-Reply-To: <593934.rc4762590156@nixpkgs.nixlore.dev>
References: <593934@nixpkgs.nixlore.dev> <593934.rc4762590156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593934#discussion_r4763380397
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -66,7 +66,7 @@ let
>        + ''
>          substituteInPlace config --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
>        ''
> -      + lib.optionalString stdenv.hostPlatform.isMusl ''
> +      + lib.optionalString (stdenv.hostPlatform.isMusl && lib.versionOlder version "4.0") ''

Makes sense, thanks for pointing this out!
