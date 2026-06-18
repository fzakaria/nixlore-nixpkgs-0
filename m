From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wasilibc: 27 -> 32
Date: Thu, 18 Jun 2026 10:22:22 +0000
Message-ID: <532941.rc3435025850@nixpkgs.nixlore.dev>
In-Reply-To: <532941.patch.a8a9a362ee5d@nixpkgs.nixlore.dev>
References: <532941@nixpkgs.nixlore.dev> <532941.patch.a8a9a362ee5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532941#discussion_r3435025850
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
> @@ -28,45 +45,29 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
> [...]
> -      "SYSROOT_INC:=$SYSROOT_INC"
> -      "SYSROOT_SHARE:=$SYSROOT_SHARE"
> -      "TARGET_TRIPLE:=${stdenvNoLibc.system}"
> -      ${lib.strings.optionalString enablePosixThreads "THREAD_MODEL:=posix"}
> -    )
> -  '';
> +  cmakeFlags = [
> +    "-DBUILTINS_LIB=${llvmPackages.compiler-rt}/lib/wasi/libclang_rt.builtins-wasm32.a"

The path is empirically derived and a slight mystery to me why it looks as it does. Guidance on any proper ways to write this welcome.
