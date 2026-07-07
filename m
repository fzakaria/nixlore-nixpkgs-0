From: "packetThrower" <packetThrower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zorite: init at 0.13.0
Date: Tue, 07 Jul 2026 22:50:11 +0000
Message-ID: <539400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539400
X-GitHub-Login: packetThrower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: **Zorite**, a local-first Markdown daily-journal desktop app (Rust + [GPUI](https://www.gpui.rs/)) — wiki-links and backlinks, freeform whiteboards, PDF viewing/annotation with fillable AcroForm fields, and typeset LaTeX math. GPL-3.0-or-later. Homepage: https://github.com/packetThrower/zorite

I'm the upstream author. Releases are tagged `vX.Y.Z`, and `passthru.updateScript = nix-update-script` is wired so r-ryantm can handle future bumps.

Packaging notes:
- A single `cargoHash` (fetchCargoVendor) covers the git dependencies (gpui pinned to a zed-industries/zed rev, plus a few sibling git crates).
- `perl` in `nativeBuildInputs`: rusqlite's `bundled-sqlcipher-vendored-openssl` builds OpenSSL from source, whose build system is perl.
- gpui dlopens Vulkan and the Wayland/X11 client libraries at runtime rather than linking them, hence the `patchelf --add-rpath` in `postFixup` (same pattern as `zed-editor`).

**Automation disclosure** (per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)): this derivation and PR text were drafted with an LLM-based tool (Claude) operated by me, and I reviewed them before submission. Verification of the output: this exact `package.nix` was built successfully in upstream CI on x86_64-linux ([run](https://github.com/packetThrower/zorite/actions/runs/28896029538)) and aarch64-linux ([run](https://github.com/packetThrower/zorite/actions/runs/28902045724)).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. *(the binary links cleanly against store paths; the app itself is exercised heavily upstream on the same tag)*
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539400
base-commit: 2aa80e5615b9c9c08575683e237413e6bcba6725
