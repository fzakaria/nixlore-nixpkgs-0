From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 07:13:21 +0000
Message-ID: <445812.c3332495862@nixpkgs.nixlore.dev>
In-Reply-To: <445812@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#issuecomment-3332495862
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445812`
Commit: `1500036ee09f52f110dc64e2975d224d61434687`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :x: 24 packages failed to build:

- libsignal-ffi
- open-webui
- open-webui.dist
- python312Packages.ddgs
- python312Packages.ddgs.dist
- python312Packages.duckduckgo-search
- python312Packages.duckduckgo-search.dist
- python312Packages.primp
- python312Packages.primp.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.duckduckgo-search
- python313Packages.duckduckgo-search.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- signal-desktop

  :white_check_mark: 8 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- ustreamer

---

Error logs: `x86_64-linux`

libsignal-ffi
<pre>3   | ...512 : i32 = 2054 ; pub const SSL_CURVE_SECP256R1 : i32 = 23 ; pub const SSL_CURVE_SECP384R1 : i32 = 24 ; pub const SSL_CURVE_SECP521R1...
    |                       ----------------------------------- similarly named constant `SSL_CURVE_SECP256R1` defined here

error[E0531]: cannot find unit struct, unit variant or constant `SSL_CURVE_SECP224R1` in crate `ffi`
   --> /build/libsignal-ffi-0.80.3-vendor/boring-4.18.0/src/ssl/mod.rs:777:18
    |
777 |             ffi::SSL_CURVE_SECP224R1 => Some(ffi::NID_secp224r1),
    |                  ^^^^^^^^^^^^^^^^^^^ help: a constant with a similar name exists: `SSL_CURVE_SECP256R1`
    |
   ::: /build/source/target/x86_64-unknown-linux-gnu/release/build/boring-sys-2773a803d833ebfc/out/bindings.rs:3:253192
    |
3   | ...512 : i32 = 2054 ; pub const SSL_CURVE_SECP256R1 : i32 = 23 ; pub const SSL_CURVE_SECP384R1 : i32 = 24 ; pub const SSL_CURVE_SECP521R1...
    |                       ----------------------------------- similarly named constant `SSL_CURVE_SECP256R1` defined here

   Compiling zkgroup v0.9.0 (/build/source/rust/zkgroup)
   Compiling hyper v1.6.0
Some errors have detailed explanations: E0425, E0531.
For more information about an error, try `rustc --explain E0425`.
error: could not compile `boring` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
