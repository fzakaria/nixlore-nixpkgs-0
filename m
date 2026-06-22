From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 13:45:10 +0000
Message-ID: <534075.rc3452676283@nixpkgs.nixlore.dev>
In-Reply-To: <534075.rc3452490651@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.rc3452490651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452676283
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix

I dug into this more. `tree-sitter.withPlugins` would not give us wasm parsers either; it only links the existing native grammar outputs (`${grammar}/parser`) as `*.so`.

`tree-sitter.override { wasmSupport = true; }` only enables wasm loading support in libtree-sitter / tree-sitter-cli. It does not change `buildGrammar` output. Current `buildGrammar` still compiles native parser shared objects.

To actually ship wasm parsers we would need a separate wasm grammar builder using `tree-sitter build --wasm` with a WASI SDK (`TREE_SITTER_WASI_SDK_PATH`). That would produce `tree-sitter-<lang>.wasm` / `<lang>.wasm` artifacts, then Neovim could load those when built with `ENABLE_WASMTIME`.

So I think that is separate follow-up work:
1. add a wasm-capable grammar builder in `tree-sitter`,
2. decide whether to build Neovim’s pinned parsers as wasm, native, or both,
3. measure closure/runtime impact.

For this PR, I'd rather keep Neovim’s current pinned native parsers. The wasm change here only adds runtime support for users/plugins to load wasm parsers explicitly.
