From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.cargoSetupHook: more devendoring
Date: Mon, 09 Nov 2026 17:12:31 +0000
Message-ID: <585015.c6746423960@nixpkgs.nixlore.dev>
In-Reply-To: <585015@nixpkgs.nixlore.dev>
References: <585015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585015#issuecomment-6746423960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build wayvr after commenting out the `SHADERC_LIB_DIR` env var, I get the following build error:

```
wayvr> warning: shaderc-sys@0.8.3: shaderc: searching native shaderc libraries in 'nixpkgs.ZLuB/use/system/library/lib/shaderc'
wayvr> warning: shaderc-sys@0.8.3: shaderc: the given search path '"nixpkgs.ZLuB/use/system/library/lib/shaderc"' is relative; path must be relative to shaderc-sys crate, likely not your current working directory
wayvr> warning: shaderc-sys@0.8.3: shaderc: Os { code: 2, kind: NotFound, message: "No such file or directory" }
wayvr> warning: shaderc-sys@0.8.3: shaderc: failed to canonicalize the given search path '"nixpkgs.ZLuB/use/system/library/lib/shaderc"'
wayvr> warning: shaderc-sys@0.8.3: shaderc: cannot find native shaderc library on system; falling back to build from source
wayvr> error: failed to run custom build command for `shaderc-sys v0.8.3`
wayvr> 
wayvr> Caused by:
wayvr>   process didn't exit successfully: `/build/source/target/release/build/shaderc-sys-bf4e153c02023e36/build-script-build` (exit status: 101)
wayvr>   --- stdout
wayvr>   cargo:warning=shaderc: searching native shaderc libraries in 'nixpkgs.ZLuB/use/system/library/lib/shaderc'
wayvr>   cargo:warning=shaderc: the given search path '"nixpkgs.ZLuB/use/system/library/lib/shaderc"' is relative; path must be relative to shaderc-sys crate, likely not your current working directory
wayvr>   cargo:warning=shaderc: Os { code: 2, kind: NotFound, message: "No such file or directory" }
wayvr>   cargo:warning=shaderc: failed to canonicalize the given search path '"nixpkgs.ZLuB/use/system/library/lib/shaderc"'
wayvr>   cargo:warning=shaderc: cannot find native shaderc library on system; falling back to build from source
wayvr> 
wayvr>   --- stderr
wayvr> 
wayvr>   thread 'main' (5297) panicked at /build/wayvr-26.8.0-vendor/source-registry-0/shaderc-sys-0.8.3/build/cmd_finder.rs:55:13:
wayvr> 
wayvr> 
wayvr>   couldn't find required command: "cmake"
wayvr> 
wayvr> 
wayvr>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
wayvr> warning: build failed, waiting for other jobs to finish...
```

So I'd say this works for shaderc (unless cmake is available :/)
