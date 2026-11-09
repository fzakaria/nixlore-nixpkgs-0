From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: use system aws-lc and sqlite
Date: Mon, 09 Nov 2026 14:42:15 +0000
Message-ID: <585485.rc4513969844@nixpkgs.nixlore.dev>
In-Reply-To: <585485.rc4513935364@nixpkgs.nixlore.dev>
References: <585485@nixpkgs.nixlore.dev> <585485.rc4513935364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585485#discussion_r4513969844
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -21,7 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  buildInputs = [
> +    aws-lc
> +    sqlite
> +  ];
> +
>    nativeBuildInputs = [
> +    pkg-config
>      rustPlatform.bindgenHook

I do get an error message when removing `pkg-config` from the nativeBuildInputs

```
error: Cannot build '/nix/store/4p6jxl23x4nzlnmwk4j2dsqh1w6j77dd-eilmeldung-1.10.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/m6wr2hsfrqmvwd34r9x23ag4vsnng3s7-eilmeldung-1.10.0
       Last 25 log lines:
       >   cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_STATIC
       >   cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_DYNAMIC
       >   cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
       >   cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
       >   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
       >   cargo:rerun-if-env-changed=PKG_CONFIG_PATH
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
       >
       >   --- stderr
       >
       >   thread 'main' (1432) panicked at /build/eilmeldung-1.10.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
       >   AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
       >   Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
       >   Re-run with `-vv` to see why each discovered candidate was rejected.
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
```
