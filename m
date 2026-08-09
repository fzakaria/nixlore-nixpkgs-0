From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Sun, 09 Aug 2026 16:35:39 +0000
Message-ID: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `openlogi` 0.3.4 -> 0.6.25 and adds `x86_64-linux` / `aarch64-linux` alongside the existing Darwin support.

Changelog: https://github.com/AprilNEA/OpenLogi/releases/tag/v0.6.25

Split into two commits: the version bump (which Darwin needs on its own — see below), then the Linux platform work.

### Why now

Upstream has shipped Linux `.deb`/`.rpm` artifacts since 0.6.19, but the GUI panicked on startup there (a `RefCell` double-borrow when the theme was applied from inside the XDG portal appearance callback, AprilNEA/OpenLogi#337). That was fixed in 0.6.20, and 0.6.21 added a Linux client-side titlebar. The build needs no patching — only the GPUI runtime dependencies and packaging.

### Packaging changes the version alone doesn't explain

* **`preBuild` is gone, and this bump requires that.** 0.6.x no longer ships `design/icon/openlogi.svg`, so rendering the icon there would fail on a missing file. Upstream has committed a prebuilt `crates/openlogi-gui/icon/AppIcon.icns` since 0.6.19, which `cargo-bundle` picks up directly — dropping both `resvg` and `libicns` from `nativeBuildInputs`. The rest of the hook scrubbed `crates/openlogi-gui/assets`, a directory the release tarball does not contain: `cargo-bundle` resolves the crate's `resources = ["assets/**/*"]` with a plain glob, and a glob matching nothing is not an error, so creating it empty changed no bundle either.
* **`OPENLOGI_THEMES_DIR` and the extra source.** `crates/openlogi-gui/build.rs` now embeds the upstream gpui-component themes at build time. Those JSON files live at the gpui-component repo *root*, next to rather than inside the crate, and cargo vendoring only takes crates — so `build.rs`'s `cargo metadata` walk finds no ancestor containing `themes/catppuccin.json` and panics. Fetching the exact rev `Cargo.lock` pins gpui-component 0.5.2 to, and setting the documented `OPENLOGI_THEMES_DIR` escape hatch, is the smallest fix I found. (It has to go through `env` because `__structuredAttrs` keeps plain attrs out of the build environment.) I looked for a way to avoid the second source and could not find one: `fetchCargoVendor` clones the whole repo but keeps only the crate subtree (`copy_and_patch_git_crate_subtree`), `rustPlatform.importCargoLock` does the same, and reading the rev out of `Cargo.lock` at eval time would be IFD. Since that leaves the rev duplicated with nothing keeping it in sync, `postPatch` asserts the two still agree — the same guard `pkgs/by-name/mo/moonshine` uses for `inputtino`. A stale pin then fails in `patchPhase` instead of silently embedding themes from the wrong revision.
* **Linux packaging comes from `$src`.** The udev rule, desktop entry and systemd user unit are installed from `packaging/linux/` rather than authored in the derivation — they are the same files upstream feeds to nfpm for the `.deb`. Only the unit is modified, to rewrite its hardcoded `/usr/bin` `ExecStart` to the store path (upstream's `install.sh` does the same for a custom `PREFIX`).
* **Three binaries on Linux, two on Darwin.** `openlogi-agent` is the daemon the GUI talks to over `agent.sock` for device control; it gained Linux support in 0.6.19. Darwin's build is otherwise untouched.
* **The GUI needs a wrapper on Linux.** GPUI (Blade) `dlopen()`s its Vulkan/Wayland/GL backends, so they are invisible to the linker.

### Platform coverage

I have no Darwin machine, so the Darwin builds come from `nixpkgs-review-gha`. On `99b6243` it built `openlogi` on `x86_64-linux`, `aarch64-linux` and `aarch64-darwin` (sandbox relaxed); `x86_64-darwin` reports no rebuilds. That covers the part of the bump I could not check myself — Darwin's `installPhase` now consumes the committed `.icns` instead of generating one, and `cargo-bundle` still produces a valid `.app` from it.

What is still unverified anywhere: nobody has **launched the GUI on macOS**. A successful build is not a smoke test, and `versionCheckHook` only exercises the CLI binary. cc @imcvampire as maintainer.

On Linux the upstream workspace test suite (`cargoTestFlags = [ "--workspace" ]`) runs in the sandbox and passes: 796 tests, 0 failures, so Linux is not getting weaker test coverage than Darwin.

### Disclosure

This contribution was prepared with AI assistance (Claude Code, `claude-opus-5`), including this pull request description. Each commit carries an `Assisted-by:` trailer. I have reviewed the derivation and the reasoning behind each packaging decision above, and am accountable for it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550846
base-commit: 90a14fe35596deacf452adb9029ed16c08e2781c
