From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: drop obsolete async_posix.h musl patch
Date: Tue, 01 Dec 2026 23:36:56 +0000
Message-ID: <593934.rc4762590156@nixpkgs.nixlore.dev>
In-Reply-To: <593934.patch.454d558ac851@nixpkgs.nixlore.dev>
References: <593934@nixpkgs.nixlore.dev> <593934.patch.454d558ac851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593934#discussion_r4762590156
X-GitHub-Login: whispersofthedawn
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

it seems like it's gated on glibc in openssl 3.5, too: https://github.com/openssl/openssl/blob/a36f4121a0ff0bab2f45d7c6d8e641212bf48786/crypto/async/arch/async_posix.h#L21-L22. seems like this was fixed way back in openssl 3.0: https://github.com/openssl/openssl/commit/9d71a24ebf57e7157888af1ca587eafe914bf96f. can we just remove this block completely?

for historical context, it was introduced to nixpkgs way back in 2018: https://github.com/NixOS/nixpkgs/commit/7ea0904347c137b0a02e0a5c8d2bfc282a93ae81
