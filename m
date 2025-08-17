From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: unpin GCC
Date: Sun, 17 Aug 2025 21:24:04 +0000
Message-ID: <434553.rc2281025799@nixpkgs.nixlore.dev>
In-Reply-To: <434553.rc2281017369@nixpkgs.nixlore.dev>
References: <434553@nixpkgs.nixlore.dev> <434553.rc2281017369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434553#discussion_r2281025799
X-GitHub-Login: emilazy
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

I tried `HEAD` and it failed in exactly the same way. This is internal to `sgx-sdk` and this version more closely matches the version pinned as a submodule in that repository (though it’s actually a patch version bump ahead), so I’m inclined to leave it to the `sgx-sdk` maintainers to handle bumping it, given that it doesn’t affect the warning.
