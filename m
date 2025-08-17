From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: unpin GCC
Date: Sun, 17 Aug 2025 20:52:38 +0000
Message-ID: <434553.rc2281017369@nixpkgs.nixlore.dev>
In-Reply-To: <434553.patch.0ef1fe5c042f@nixpkgs.nixlore.dev>
References: <434553@nixpkgs.nixlore.dev> <434553.patch.0ef1fe5c042f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434553#discussion_r2281017369
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
> @@ -1,13 +1,13 @@
> [...]
>    openssl,
>    python3,
>    extraCmakeFlags ? [ ],
>  }:
> -gcc11Stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    pname = "ipp-crypto";
>    version = "2021.11.1";

This seems to be outdated, upstream seems to have changed its tags:

https://github.com/intel/cryptography-primitives/tags

Maybe a newer version builds differently?
