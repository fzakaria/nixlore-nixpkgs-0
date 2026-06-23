From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 19:46:56 +0000
Message-ID: <534687.c4782870792@nixpkgs.nixlore.dev>
In-Reply-To: <534687@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#issuecomment-4782870792
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > #521961 is broader: it fixes the installed `tree-sitter` CLI / `webUISupport` path, where users run `tree-sitter build --wasm` outside stdenv. That needs a wrapper around `$out/bin/tree-sitter` so `TREE_SITTER_WASI_SDK_PATH` and linker PATH are present at runtime.
> 
> That sounds right. Does that solution make sense and would it also make sense to use that approach here?

Its approach might be right for what it targets: the installed CLI, where `tree-sitter build --wasm` runs *outside* stdenv and needs `TREE_SITTER_WASI_SDK_PATH`, `lld` on `PATH`, and the wasm-ld wrapper present at runtime.

I don't think we want it *here*, though. This PR builds grammars inside a derivation under `pkgsCross.wasi32`, where the WASI clang + wasm-ld toolchain is already a build input. `tree-sitter build --wasm` is itself a [wrapper](https://github.com/tree-sitter/tree-sitter/blob/cd5b087cd9f45ca6d93ab1954f6b7c8534f324d2/crates/loader/src/loader.rs#L1286-L1327) that shells out to clang and wasm-ld, the same compile-and-link this PR does explicitly. Routing through the CLI here would pull the #521961 wrapper plus a wasi-sdk in as build deps of every grammar, to produce output we already build directly and reproducibly. So I'd keep them complementary: #521961 fixes the runtime CLI, this fixes in-tree grammar builds.

Happy to revisit if maintaining the flags ourselves drifts from upstream, but it's a small stable set right now (`--export`, `--no-entry`, `-nostdlib`, hidden visibility).
