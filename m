From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Fri, 03 Oct 2025 22:05:25 +0000
Message-ID: <443183.c3367350145@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3367350145
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like people beat me to the error message, but here's a minimal example of this occurring in a cargo project: https://github.com/insipx/wasm-bindgen-cli-nix-example

if wasm-bindgen in the flake and in Cargo.toml aren't both matched, wasm-bindgen will fail with the error pasted into the readme

> In Nixpkgs, there's no 1:1 mapping of crates to derivations, and by and large the Cargo lock files from upstream are respected. So some packages use a version of wasm-bindgen (the crate) in their lock file and also need to run wasm-bindgen-cli during the build, and these need to be the same version.

this is correct. if users have a cargo project on `0.2.100` and run `nix flake update` to 104, their builds will break until they update to `0.2.104` in their cargo project.
