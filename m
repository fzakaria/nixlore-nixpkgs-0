From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: unpin GCC
Date: Sun, 17 Aug 2025 21:23:57 +0000
Message-ID: <434553.rc2281025770@nixpkgs.nixlore.dev>
In-Reply-To: <434553.rc2281016690@nixpkgs.nixlore.dev>
References: <434553@nixpkgs.nixlore.dev> <434553.rc2281016690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434553#discussion_r2281025770
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
> @@ -25,6 +25,12 @@ gcc11Stdenv.mkDerivation rec {
>    ]
>    ++ extraCmakeFlags;
>  
> +  # Yes, it seems bad for a cryptography library to trigger this
> +  # warning. We previously pinned an EOL GCC which avoided it, but this
> +  # issue is present regardless of whether we use a compiler that flags
> +  # it up or not; upstream just doesn’t test with modern compilers.
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow";

Hmm, that doesn’t seem to include the default‐error warning that breaks the build here, and triggers even without `-Wall`, so I’m not sure it’s directly related other than … being a reason I wouldn’t use this library for anything myself.

They [nominally claim support for GCC 14](https://github.com/intel/cryptography-primitives/blob/v1.2.0/BUILD.md#linux-os), though. Go figure. I could report an issue upstream if you want, but the [upstream responses](https://github.com/intel/cryptography-primitives/issues/80) are generally not very encouraging.
