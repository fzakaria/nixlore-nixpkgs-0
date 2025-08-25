From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust needs target_env for conditional compilation
Date: Mon, 25 Aug 2025 18:06:43 +0000
Message-ID: <436832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436832
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`target_env` is a way of querying the target platform Rust code will run on, used for conditional compilation.](https://doc.rust-lang.org/reference/conditional-compilation.html#r-cfg.target_env)

Rust's target platform information is reflected in Nix as `stdenv.*platform.rust.platform`, and presently [doesn't include `env`](https://github.com/NixOS/nixpkgs/blob/435da4fd302aeb7d601f261cb6234e57727b333a/lib/systems/default.nix#L423) unless you explicitly include it. [`buildRustCrate` also hard-codes `target_env` to `gnu`.](https://github.com/NixOS/nixpkgs/blob/1a3c1b05ceee89de9c99491f1557a21ecf022572/pkgs/build-support/rust/build-rust-crate/configure-crate.nix#L150)

Presumably this was fine at one point, but (in Rust terminology) `wasm32-wasip1` and `wasm32-wasip1` share `arch` and `os` values, being differentiated only by `env`, and there is already code out there in the wild that uses `target_env` for conditional compilation.

If the entire Rust part of the build from dependency/feature resolution down is being driven by Cargo, then the status quo is still fine - Cargo knows the mapping from Rust's target names to `target_env` values (or maybe it queries rustc for them; I don't actually know). However, if you're using Nix to drive Rust builds (e.g., with crate2nix), this is a problem: nix-community/crate2nix#402 has a demonstration of this blowing up (though that bug's really in crate2nix, it applies morally to Nixpkgs' handling of `env` as well, and a pure `buildRustCrate` invocation could fail the same way).

The problem is that `target_env` is arbitrary and not very predictable; it's a function of the target 'triple', but doesn't correspond exactly to any single part of it and has special cases. If Nixpkgs could just ask rustc interactively for the target platform's information (e.g., `rustc --print cfg --target wasm32-wasip2`), that'd be great, but that's not an option.

There's a further complication that, as `buildRustCrate` (and crate2nix) set `env` to `"gnu"` unconditionally but the default case probably has to be `""`, a partialy-wrong mapping that misses some cases where that condition really does obtain would break certain builds that were working and really should work as written on a Nixpkgs upgrade. Maybe that hazard is tolerable, but it makes me feel a bit queasy.

Maybe the dumbest solution would be to programmatically get the `target_env` from every target Rust supports (`rustc --print target-list` and then `rustc --print cfg --target $TARGET` would do it; perhaps there's a better way) and dump that in to Nixpkgs as an attrset. I can't give a concrete reason why this wouldn't work except that it would be very funny.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436832
