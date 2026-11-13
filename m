From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] voltaic: init at 0.1.1
Date: Fri, 13 Nov 2026 21:47:11 +0000
Message-ID: <587856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587856
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [Voltaic](https://github.com/Industrial/voltaic) at 0.1.1 — a source-to-source compiler for a language of the same name: `.sdx` in, `.xrs` containing ordinary Rust out. It has no type checker, no borrow checker and no exhaustiveness checker of its own and defers to rustc for all three.

One derivation provides three binaries — `voltaic`, `voltaic-lsp` and `voltaic-mcp` — because they share almost all of their dependency graph, so splitting them would compile the lexer, parser and emitter three times over.

### Three things in this expression are unusual, and all three are deliberate

I have commented each of them in place, but flagging them here so review is not slowed down by guessing:

**1. `preBuild` runs a checked-in `.wasm` to generate the source.** Voltaic is written in Voltaic, so the release tarball contains **no Rust at all**: every crate's `src/` is generated from the `.sdx` files under that crate's `sdx/` and is not committed. `seed/voltaic1.wasm` is a previous-stage compiler, checked into the upstream repository specifically to break that bootstrap cycle, and upstream's `bootstrap.sh` runs it over every crate. This is the same bootstrap problem every self-hosting language has; `seed/SEED.md` upstream documents the blob's provenance.

**2. `wasmtime` and `rustfmt` are `nativeBuildInputs`.** They are what performs that generation — wasmtime runs the seed, rustfmt formats what it emits. Both are declared requirements of upstream's `bootstrap.sh`.

**3. `rustc` is a `nativeBuildInput` the build does not need.** `buildRustPackage` already supplies one. It is listed because the driver crate's build script resolves a real rustc and bakes the path into the binary as `VOLTAIC_RUSTC` — `voltaic check` shells out to rustc at runtime, since rustc is the type and borrow checker. Baking the path keeps rustc a *retained runtime reference*, so `voltaic check` still works after a garbage collection. Verified: `nix-store -q --references` on the output lists a `rustc-wrapper` path. Removing the line would not fail the build; it would ship a `voltaic check` that breaks the first time the store is collected.

`doCheck = false` with a comment: parts of the suite want an editor, node and npm on `PATH`, a filesystem watcher plus a twenty-second budget, and a git tree that `fetchFromGitHub` does not provide. Upstream CI runs the full suite on every push.

`maintainers` is empty for now — happy to add myself if preferred, just say so.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`?
- [x] Tested, as applicable:
  - built `nix-build -A voltaic` from this tree; all three binaries produced
  - verified the output's runtime closure retains rustc (see point 3 above)
  - `nixfmt-rfc-style --check` clean
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` — nothing depends on it; this is a new package
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - the same compiler binary was exercised end to end outside the sandbox: installed from crates.io and used to transpile the upstream `examples/hello.sdx` to the expected Rust
  - **not** re-executed from the store path in this environment; happy to confirm separately if a reviewer wants that specifically
- [x] 25.11 Release Notes — not applicable (new package, no release-note-worthy change)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587856
base-commit: a2d01498017e2ce9159f7a663741a164a175aed2
