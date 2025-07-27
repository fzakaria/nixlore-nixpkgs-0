From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailwindcss_4: build from source
Date: Sun, 27 Jul 2025 09:40:33 +0000
Message-ID: <428572.c3124267190@nixpkgs.nixlore.dev>
In-Reply-To: <428572@nixpkgs.nixlore.dev>
References: <428572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428572#issuecomment-3124267190
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 when trying to build the package compilation fails at one step with

```
       >    Compiling build_helper v0.1.0 (/build/rustc-1.88.0-src/src/build_helper)
       >     Finished `dev` profile [unoptimized] target(s) in 24.78s
       > WARNING: The `change-id` is missing in the `bootstrap.toml`. This means that you will not be able to track the major changes made to the bootstrap configurations.
       > NOTE: to silence this warning, add `change-id = 140732` or `change-id = "ignore"` at the top of `bootstrap.toml`
       >
       > thread 'main' panicked at src/bootstrap/src/core/build_steps/compile.rs:423:13:
       > Target "wasm32-wasip1-threads" does not have a "wasi-root" key in bootstrap.toml or `$WASI_SDK_PATH` set
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > Build completed unsuccessfully in 0:00:41
       > make: *** [Makefile:19: all] Error 1
```

so I added the target `wasm32-wasip1-threads` to rustc but where do I have to set wasi-root or WASI_SDK_PATH? do we have to package wasi-sdk or would wasilibc also work?
