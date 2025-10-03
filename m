From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Fri, 03 Oct 2025 21:52:19 +0000
Message-ID: <443183.c3367317500@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3367317500
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a `wasm-bindgen` derivation in the tree. What I understand you to mean:

1. There's a crate called `wasm-bindgen`. It lets you annotate Rust code with `#[wasm_bindgen]` to expose functions, types, and methods to JavaScript (and sometimes vice versa). When you compile with `--target wasm32-unknown-unknown`, the crate inserts the necessary glue code into the `.wasm` so that JS can call your Rust functions (and so that Rust can call JS APIs).
2. There's a command-line tool called `wasm-bindgen-cli`. It processes the raw .wasm file produced by cargo build and generates JavaScript (or TypeScript) bindings that know how to talk to your wasm module, as well as the cleaned-up `.wasm` binary with exports/imports wired correctly.

In Nixpkgs, there's no 1:1 mapping of crates to derivations, and by and large the Cargo lock files from upstream are respected. So some packages use a version of `wasm-bindgen` (the crate) in their lock file and also need to run `wasm-bindgen-cli` during the build, and these need to be the same version.

Is that correct?
