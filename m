From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Mon, 20 Oct 2025 14:05:58 +0000
Message-ID: <448952.c3422233793@nixpkgs.nixlore.dev>
In-Reply-To: <448952@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#issuecomment-3422233793
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [cloudflare/boring#340](https://github.com/cloudflare/boring/issues/340) makes it sound like we could use any version of boringssl as long as we set the correct environment variables. Afaict we don't need special features that require patching boringssl, do we?

The issue is not cloudflare/boring but the fork boring2, used by this Python module. It adds TLS fingerprinting features through patches, and these seem to be required by primp. We have packages depending on cloudflare/boring that build just fine with the latest boringssl, e.g. libsignal-ffi.

Tested this package myself with latest unpatched boringssl:
```
       last 25 log lines:
       >      |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^ help: a function with a similar name exists: `SSL_CTX_set_custom_verify`
       >      |
       >     ::: /private/tmp/nix-build-python3.13-primp-0.15.0.drv-0/source/target/aarch64-apple-darwin/release/build/boring-sys2-140f0d067821dee4/out/bindings.rs:3:946986
       >      |
       > 3    | ... { pub fn SSL_CTX_set_custom_verify (ctx : * mut SSL_CTX , mode : :: std :: os :: raw :: c_int , callback : :: std :: option :: Option < unsafe extern "C" fn (ssl : * mut SSL , out_alert : * mut u8) -> ssl_verify_result_t >) ; } ...
       >      |       ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- similarly named function `SSL_CTX_set_custom_verify` defined here
       >
       > error[E0425]: cannot find function, tuple struct or tuple variant `SSL_CTX_set_extension_permutation` in crate `ffi`
       >     --> /private/tmp/nix-build-python3.13-primp-0.15.0.drv-0/primp-0.15.0-vendor/boring2-4.15.11/src/ssl/mod.rs:1933:22
       >      |
       > 1933 |             cvt(ffi::SSL_CTX_set_extension_permutation(
       >      |                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in `ffi`
       >
       > error[E0425]: cannot find function, tuple struct or tuple variant `SSL_CTX_set_extension_permutation` in crate `ffi`
       >     --> /private/tmp/nix-build-python3.13-primp-0.15.0.drv-0/primp-0.15.0-vendor/boring2-4.15.11/src/ssl/mod.rs:1951:22
       >      |
       > 1951 |             cvt(ffi::SSL_CTX_set_extension_permutation(
       >      |                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in `ffi`
       >
       > Some errors have detailed explanations: E0425, E0531.
       > For more information about an error, try `rustc --explain E0425`.
       > error: could not compile `boring2` (lib) due to 27 previous errors
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
```
