From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move wasi32 system to wasm32-wasip1 target
Date: Fri, 22 Aug 2025 19:13:32 +0000
Message-ID: <435954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435954
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, nixpkgs defines the wasm32-wasip1 target to have the triple `wasm32-unknown-wasi`:
https://github.com/NixOS/nixpkgs/blob/c3e6e6abcaf8b86c1c8b485f1c3181ea29d71cff/lib/systems/examples.nix#L417-L420

This seems to already have caused some confusion:
https://github.com/NixOS/nixpkgs/blob/c40257077b8bea03eb2af986ff504ec04e51fd7b/lib/systems/default.nix#L494-L499

A new Rust compiler doesn't accept `wasm32-unknown-wasi` as a target triple anymore, and clang seems to alias `wasm32-unknown-wasi` to `wasm32-wasip1`, which is the now preferred target name.

I'm unsure whether this will cause any breakage, but as far as I understand these targets behave equivalently.

It might make sense to define a new system `wasi32_1p` and `wasi32_2p` altogether to disambiguate between these 2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435954
