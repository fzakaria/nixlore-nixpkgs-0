From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 18:43:41 +0000
Message-ID: <534687.c4782374470@nixpkgs.nixlore.dev>
In-Reply-To: <534687@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#issuecomment-4782374470
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I see why you were asking about it. They address the same upstream WASI SDK download path, but at different layers.

This PR only uses `pkgsCross.wasi32.stdenv.cc` inside the grammar builder derivation, where stdenv setup hooks are active. `TREE_SITTER_WASI_SDK_PATH` prevents `tree-sitter build --wasm` from trying to download upstream wasi-sdk.

#521961 is broader: it fixes the installed `tree-sitter` CLI / `webUISupport` path, where users run `tree-sitter build --wasm` outside stdenv. That needs a wrapper around `$out/bin/tree-sitter` so `TREE_SITTER_WASI_SDK_PATH` and linker PATH are present at runtime.
