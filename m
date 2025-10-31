From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Fri, 31 Oct 2025 10:19:37 +0000
Message-ID: <457185.c3472338886@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3472338886
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a rustc build failure on x86_64-linux :thinking: 

```
   Compiling clap_derive v4.5.18
   Compiling serde_derive v1.0.215
   Compiling bstr v1.10.0
   Compiling globset v0.4.15
   Compiling opener v0.8.2
   Compiling ignore v0.4.23
   Compiling clap v4.5.20
   Compiling clap_complete v4.5.37
   Compiling build_helper v0.1.0 (/build/rustc-1.91.0-src/src/build_helper)
    Finished `dev` profile [unoptimized] target(s) in 17.96s
WARNING: The `change-id` is missing in the `bootstrap.toml`. This means that you will not be able to track the major changes made to the bootstrap configura>
NOTE: to silence this warning, add `change-id = 146435` or `change-id = "ignore"` at the top of `bootstrap.toml`

thread 'main' (1745) panicked at src/bootstrap/src/core/sanity.rs:341:17:
Clang is required to build C code for Wasm targets, got `gcc` instead
this is because compiler-builtins is configured to build C source. Either ensure Clang is used, or adjust this configuration.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Build completed unsuccessfully in 0:00:18
make: *** [Makefile:19: all] Error 1
```
