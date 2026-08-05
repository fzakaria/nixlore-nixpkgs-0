From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 05 Aug 2026 00:19:43 +0000
Message-ID: <549345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `buzz-desktop` 0.5.22, the desktop client for
[Buzz](https://github.com/block/buzz). This supersedes the 0.5.20 revision that
was previously on this PR; 0.5.22 is the current upstream desktop release.

On `x86_64-linux`, the package wraps upstream's hash-pinned AppImage, which
includes the release-only `mesh-llm` feature. The FHS environment supplies the
runtime GStreamer, OpenSSL, Git, FFmpeg, and Ayatana AppIndicator libraries. The
wrapper removes the conflicting bundled OpenSSL libraries, restores the
GStreamer plugin path, and hides `APPIMAGE` so the immutable Nix installation is
not treated as self-updatable.

On `aarch64-darwin`, the package builds the tagged Tauri source and imports the
six matching hash-pinned release sidecars. It aligns the deployment target with
Nixpkgs, does not compile in Tauri's updater plugin, and re-signs the final
bundle ad hoc with hardened runtime. Only the main process receives camera,
microphone, and library-validation entitlements; the imported sidecars receive
empty entitlements. The Darwin source build uses Cargo's default features, so
it does not claim the optional `mesh-llm` feature.

The 0.5.22 update refreshes all source/vendor hashes and the sidecar-discovery
patch. It also declares Perl as a Darwin test dependency for upstream's new
escaped-descendant process-group test, and adds Ayatana AppIndicator to the
Linux FHS closure for the tray integration.

## Validation

### `x86_64-linux`, natively on NixOS with sandboxing enabled

- `nix build .#buzz-desktop` succeeded.
- `nixpkgs-vet` reported `Validated successfully`.
- `nixpkgs-review` built `buzz-desktop` successfully.
- The desktop entry and icons are installed; the AppImage wrapper can create
  its user namespace; the FHS closure contains `libayatana-appindicator`.
- The exact result was launched in the active Hyprland session. Hyprland
  registered the `Buzz-desktop` window via XWayland, the process stayed active,
  and its startup log contained no loader, GStreamer, WebKit, or tray-library
  errors. The transient test instance was then stopped cleanly.
- `APPIMAGE` suppression was observed in Buzz's own startup log (`not an
  AppImage`).

### `aarch64-darwin`, natively on Apple Silicon

- `nix build .#buzz-desktop` succeeded.
- Rust unit tests: **3164 passed, 0 failed, 19 ignored**.
- CSP integration tests: **7 passed, 0 failed**.
- Audio-mixer diagnostic tests: **3 passed, 0 failed**.
- Install checks verified the updater is absent, the main deployment target is
  macOS 14.0, the main signature is ad hoc plus hardened runtime with exactly
  the required entitlements, all six sidecars have no entitlements, and the
  bundled `buzz --help` succeeds.
- The main application and CLI sidecar are arm64 Mach-O executables; the bundle
  identifier is `xyz.block.buzz.app`.

`nixfmt --check`, `git diff --check`, version evaluation, platform evaluation,
and maintainer evaluation also passed. `aarch64-linux` is not claimed because
upstream does not publish a Linux arm64 AppImage.

## Automation/AI disclosure

OpenAI Codex (gpt-5.6-sol) materially assisted with the package changes,
validation, commit preparation, and this pull-request description. The commit
carries the required `Assisted-by: OpenAI Codex (gpt-5.6-sol)` trailer.

Sebastian W. Friedrich reviewed the complete final diff, validation evidence,
pull-request text, and update comment. He understands the changes and accepts
responsibility for their correctness, licensing, and published text.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR (`x86_64-linux`). See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
      (The main Linux app was launched and the Darwin `buzz` sidecar was tested;
      the remaining imported sidecars were validated statically.)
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549345
base-commit: cfcd1628672a7e89d65cd6bc9b33bd2bfc223981
