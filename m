From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Fri, 03 Oct 2025 21:52:32 +0000
Message-ID: <443183.c3367317975@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3367317975
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding more to @vivax3794's comment, the main issue is that `cargo build` downloads the `wasm-bindgen` version that's defined in a project's `cargo.lock` file. Then for creating the js glue, it is using the `wasm-bindgen-cli` from nixpkgs.

If the versions don't match it returns this error:
```
wasm-bindgen --target web --no-typescript --out-dir ./target/wasm-bind ./target/wasm32-unknown-unknown/release/main.wasm
error: 

it looks like the Rust project used to create this Wasm file was linked against
version of wasm-bindgen that uses a different bindgen format than this binary:

  rust Wasm file schema version: 0.2.104
     this binary schema version: 0.2.100

Currently the bindgen format is unstable enough that these two schema versions
must exactly match. You can accomplish this by either updating this binary or
the wasm-bindgen dependency in the Rust project.

You should be able to update the wasm-bindgen dependency with:

    cargo update -p wasm-bindgen --precise 0.2.100

don't forget to recompile your Wasm file! Alternatively, you can update the
binary with:

    cargo install -f wasm-bindgen-cli --version 0.2.104

if this warning fails to go away though and you're not sure what to do feel free
to open an issue at https://github.com/rustwasm/wasm-bindgen/issues!

error: Recipe `build-wasm` failed on line 14 with exit code 1
``` 

I don't have enough experience on rust+wasm to know if updating wasm-bindgen causes any issues, but on my personal projects I didn't have any problems by upgrading and matching the versions.
