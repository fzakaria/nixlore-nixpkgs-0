From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.42 -> 0.3.1
Date: Sun, 09 Nov 2025 16:41:35 +0000
Message-ID: <440520.c3508509024@nixpkgs.nixlore.dev>
In-Reply-To: <440520@nixpkgs.nixlore.dev>
References: <440520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440520#issuecomment-3508509024
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to have multiple versions of `cargo-leptos` in nixpkgs, for the same reason we have multiple versions of `wasm-bindgen`, as `cargo-leptos` internally depends on a specific version of `wasm-bindgen` (the rust crate, not the nix package), [as seen here](https://github.com/leptos-rs/cargo-leptos/blob/52d2b279a54500b5cb3c02994562a81fc82a784c/Cargo.toml#L34).

Packages like `idmail` still need the current version of `cargo-leptos` as that one uses `wasm-bindgen 0.2.100`, but it would also make sense to have more modern versions `cargo-leptos` that depend on more modern versions of `wasm-bindgen`.

[On the other hand, it looks like the next (unreleased) version of `cargo-leptos` will actually just use `wasm-bindgen` via the CLI (which could be provided by Nix)](https://github.com/leptos-rs/cargo-leptos/pull/582), so in the future only a single version of `cargo-leptos` will be needed.

I'm not sure what the correct approach is here.
