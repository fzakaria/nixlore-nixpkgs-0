From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: add buildDocs parameter for rustdoc output
Date: Tue, 19 May 2026 16:32:48 +0000
Message-ID: <521996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521996
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustCrate has buildTests but no analogue for generating API
documentation. Producing per-crate rustdoc today requires a downstream
wrapper that intercepts the rustc invocation, strips the flags rustdoc
rejects (--crate-type, --emit, -C codegen flags, --remap-path-prefix),
re-execs rustdoc with --out-dir target/doc, special-cases
build_script_build (the build script must run with real rustc so OUT_DIR
files exist for rustdoc to resolve include!/#[path]), and overrides
installPhase to pick up target/doc instead of target/lib while stubbing
a fake $lib output. None of the argv lib.sh constructs is a stable API,
so that wrapper is brittle.

Add a buildDocs parameter that does the translation where the flag
plumbing lives:

- build-crate.nix constructs a separate LIB_RUSTDOC_OPTS string from the
  pieces rustdoc needs (--extern dep args, --cfg feature, --target,
  --edition, --extern proc_macro) and dispatches to a new build_lib_doc
  helper in lib.sh, which runs rustdoc with --out-dir target/doc.
- install-crate.nix gains a buildDocs branch that copies target/doc/ to
  $out/share/doc/.
- The derivation has only an "out" output (no "lib" stub), matching
  buildTests.
- The build script still compiles and runs with real rustc in
  configurePhase, unchanged, so OUT_DIR is populated before rustdoc.

buildDocs and buildTests are mutually exclusive (one binary harness, one
HTML tree, both want the output layout). Only library targets are
documented; binary targets are skipped — same default `cargo doc` had
until --bins/--lib were stabilised, and the simplest first cut.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521996
base-commit: 8f037759f748b15a3aa3b140038a7ccff17989ad
