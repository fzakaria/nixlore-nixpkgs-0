From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Sat, 31 Jan 2026 21:15:18 +0000
Message-ID: <483705.rc2750021932@nixpkgs.nixlore.dev>
In-Reply-To: <483705.rc2748263616@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev> <483705.rc2748263616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#discussion_r2750021932
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -14,26 +18,48 @@
> [...]
>      installShellFiles
>      makeBinaryWrapper
>      pkg-config
>    ];
>  
> -  buildInputs = [ openssl ];
> +  buildInputs = [
> +    libclang.lib

Just a note on 0.93.0: the update is currently blocked by a cargo artifact / vendoring issue.

It looks related to `fetch-cargo-vendor-util` picking up `Cargo.toml` files from examples, specifically `cargo-bindeps` metadata. For reference:

* Codex 0.93.0 `Cargo.toml`: [https://github.com/openai/codex/blob/rust-v0.93.0/codex-rs/Cargo.toml#L193](https://github.com/openai/codex/blob/rust-v0.93.0/codex-rs/Cargo.toml#L193)
* `cargo-bindeps` example in rules_rust: [https://github.com/dzbarsky/rules_rust/blob/main/examples/crate_universe/cargo_bindeps/Cargo.toml#L11](https://github.com/dzbarsky/rules_rust/blob/main/examples/crate_universe/cargo_bindeps/Cargo.toml#L11)

Is there a recommended way to avoid vendoring example crates, or would this require adjusting `fetch-cargo-vendor-util` to ignore those cases?
