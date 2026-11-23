From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 23 Nov 2026 21:26:38 +0000
Message-ID: <552103.c7114467868@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7114467868
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man am I lucky with these migrations.

Stalwart docs for 0.16 to 1.0 say:
> Before the migration starts, the deployment must meet these conditions:
> - The source runs Stalwart 0.16.27. Earlier 0.16 releases **are upgraded to 0.16.27 first**.

Bumped my flake input, got a weird error because of the `services.stalwart.provision.url{,s}` rename, took a while to troubleshoot.

Finally, I can bump from `0.16.26` to `0.16.27`!!!

You fool. You absolute buffoon. You think you can bump your flake input? You think you can update your stalwart instance? You dare come into my terminal and type `nix flake update` and `nixos-rebuild build` my config?

`error: Cannot build '/nix/store/nzxjy09nry0r6a39nn590hpcrjvh3qr1-stalwart-0.16.27.drv'.`

Compilation error trace if that helps
```rust
   ...
   Compiling wyz v0.5.1
   Compiling funty v2.0.0
warning: aws-lc-sys@0.46.0: Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
warning: aws-lc-sys@0.46.0: Value: 1 is true.
warning: aws-lc-sys@0.46.0: Emitting configuration: cargo:rustc-cfg=universal
warning: aws-lc-sys@0.46.0: Environment Variable found 'OPENSSL_DIR': '/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3>
warning: aws-lc-sys@0.46.0: Environment Variable found 'OPENSSL_LIB_DIR': '/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-opens>
warning: aws-lc-sys@0.46.0: Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: No c>
warning: aws-lc-sys@0.46.0: Only dynamic crypto library found in system install; using dynamic linking.
warning: aws-lc-sys@0.46.0: Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Fail>
error: failed to run custom build command for `aws-lc-sys v0.46.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/aws-lc-sys-694751df8c36dec8/build-script-main` (exit>
  --- stdout
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREFIX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREFIX
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREGENERATING_BINDINGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREGENERATING_BINDINGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_EXTERNAL_BINDGEN_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EXTERNAL_BINDGEN
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_ASM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_ASM
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREBUILT_NASM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREBUILT_NASM
  cargo:rerun-if-env-changed=AWS_LC_SYS_C_STD_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_C_STD
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_SMALL_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SMALL
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_JITTER_ENTROPY_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_JITTER_ENTROPY
  cargo:rerun-if-env-changed=AWS_LC_SYS_INCLUDES_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_INCLUDES
  cargo:rerun-if-env-changed=AWS_LC_SYS_SANITIZER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SANITIZER
  cargo:rerun-if-env-changed=AWS_LC_SYS_LINK_WHOLE_ARCHIVE_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_LINK_WHOLE_ARCHIVE
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_DIR
  cargo:rerun-if-env-changed=AWS_LC_SYS_USE_SYSTEM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_USE_SYSTEM
  cargo:warning=Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
  cargo:warning=Value: 1 is true.
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_BINDINGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_BINDINGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_SKIP_VERSION_CHECK_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_SKIP_VERSION_CHECK
  cargo:warning=Emitting configuration: cargo:rustc-cfg=universal
  cargo:rustc-cfg=universal
  cargo:rerun-if-env-changed=OPENSSL_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_DIR
  cargo:warning=Environment Variable found 'OPENSSL_DIR': '/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev'
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  cargo:warning=Environment Variable found 'OPENSSL_LIB_DIR': '/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib'
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: No crypto librar>
  Expected one of: libcrypto.a, libcrypto-awslc.a, libcrypto.so, libcrypto-awslc.so
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read />

  --- stderr

  thread 'main' (2073) panicked at /build/stalwart-0.16.27-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```:disappointed:
