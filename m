From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 3.6.3 -> 4.1.0, build from source
Date: Thu, 01 Oct 2026 10:43:17 +0000
Message-ID: <565131.c5929732479@nixpkgs.nixlore.dev>
In-Reply-To: <565131@nixpkgs.nixlore.dev>
References: <565131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565131#issuecomment-5929732479
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aliheidary1381 

There's something weird in the version report of the CLI though:


```
ereslibre in 🌐 hulk in .cache/nixpkgs-review/pr-565131 via ❄️  impure (review-shell)
❯ results/fermyon-spin-x86_64-linux/bin/spin --version
spin 4.1.0 (VERGEN_IDEMPOTENT_OUTPUT VERGEN_IDEMPOTENT_OUTPUT)
```

Also creating a new project based off `http-rust` for example with `results/fermyon-spin-x86_64-linux/bin/spin new sometest -t http-rust` fails to build, due to:

```
❯ cat sometest/spin.toml | grep wasm32-wasi
source = "target/wasm32-wasi/release/sometest.wasm"
command = "cargo build --target wasm32-wasi --release"
```

I guess it should do `--target wasm32-wasip1` depending on your rustc version, but that's on spin's side I guess.
