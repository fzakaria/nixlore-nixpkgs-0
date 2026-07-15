From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slint viewer: Fix macos build, compile with gettext feature
Date: Wed, 15 Jul 2026 13:00:08 +0000
Message-ID: <541996.c4980844408@nixpkgs.nixlore.dev>
In-Reply-To: <541996@nixpkgs.nixlore.dev>
References: <541996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541996#issuecomment-4980844408
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so it failed because of a dep on bonjour-sys:

```
  slint-viewer> error: failed to run custom build command for `bonjour-sys v0.4.0`
  slint-viewer> 
  slint-viewer> Caused by:
  slint-viewer>   process didn't exit successfully: `/nix/build/nix-5036-2199502088/slint-viewer-1.17.1.tar.gz/target/release/build/bonjour-sys-1382bb14deec9375/build-script-build` (exit status: 101)
  slint-viewer>   --- stderr
  slint-viewer> 
  slint-viewer>   thread 'main' (118660) panicked at /nix/build/nix-5036-2199502088/slint-viewer-1.17.1-vendor/source-registry-0/bindgen-0.72.1/lib.rs:616:27:
  slint-viewer>   Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  slint-viewer>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  slint-viewer> warning: build failed, waiting for other jobs to finish...
```

I'm guessing there's a good chance it's working on my end because I don't have sandbox enabled, so its just using libclang from my macos host. Let me try again after enabling the sandbox. I think I'll probably just need to add `rustPlatform.bindgenHook` to the dependencies under macos.
