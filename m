From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix cross build
Date: Tue, 10 Nov 2026 16:55:56 +0000
Message-ID: <582300.c6773573548@nixpkgs.nixlore.dev>
In-Reply-To: <582300@nixpkgs.nixlore.dev>
References: <582300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582300#issuecomment-6773573548
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr alone is not enough for a working fix: the build succeeds but there is an error in the logs
```
[1/2] Generating Rust bindings with bindgen-cli
FAILED: [code=1] rust/aws_lc_bindings.rs /build/source/build/rust/aws_lc_bindings.rs 
cd /build/source/build && /nix/store/byxr5vvcllqpynfarx0wqflwsrzmi7aq-cmake-4.4.4/bin/cmake -E make_directory /build/source/build/rust && /nix/store/88x9agj8xkr5cab6dimi6ax700pzdvrd-rust-bindgen-0.72.1/bin/bindgen --allowlist-file ".*(/|\\\\)openssl((/|\\\\)[^/\\\\]+)+\\.h" --allowlist-file ".*(/|\\\\)rust_wrapper\\.h" --rustified-enum point_conversion_form_t --default-macro-constant-type signed --with-derive-default --with-derive-partialeq --with-derive-eq --generate functions,types,vars,methods,constructors,destructors --rust-target 1.70 --prefix-link-name AWS_LC_ /build/source/build/include/rust_wrapper.h --output /build/source/build/rust/aws_lc_bindings.rs -- -DAWS_LC_RUST_INCLUDE_SSL -I/build/source/build/include -I/build/source/include
/nix/store/7ch1i1mrnb31aqv62yjzb4ng3chds7d0-glibc-2.44-57-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found
Unable to generate bindings: clang diagnosed error: /nix/store/7ch1i1mrnb31aqv62yjzb4ng3chds7d0-glibc-2.44-57-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found
```
This results in an empty rust bindings file

Reproduce:
```
nix-build -A pkgsCross.aarch64-multiplatform.aws-lc.dev
wc -c result-dev/share/rust/aws_lc_bindings.rs
```

fix in https://github.com/NixOS/nixpkgs/pull/586150 :)
