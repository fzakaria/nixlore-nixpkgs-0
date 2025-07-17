From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix 16 KB page size on ARM systems
Date: Thu, 17 Jul 2025 16:47:20 +0000
Message-ID: <426090.rc2213836048@nixpkgs.nixlore.dev>
In-Reply-To: <426090.rc2213271058@nixpkgs.nixlore.dev>
References: <426090@nixpkgs.nixlore.dev> <426090.rc2213271058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426090#discussion_r2213836048
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -60,12 +60,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    {
> +      OPENSSL_NO_VENDOR = true;
> +      ZSTD_SYS_USE_PKG_CONFIG = true;
> +      ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
> +      ROCKSDB_LIB_DIR = "${rocksdb}/lib";
> +    }
> +    // lib.optionalAttrs
> +      (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))

> Is this an ARM specific thing or is it a non-x86 specific thing (e.g. RISC-V)?

I'm not sure about that. The official build scripts for stalwart only do this for ARM. To my knowledge, stalwart only supports x86_64 and ARM anyway.
