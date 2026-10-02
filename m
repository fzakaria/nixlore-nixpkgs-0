From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ente-desktop: 1.7.27 -> 1.7.29
Date: Fri, 02 Oct 2026 18:52:23 +0000
Message-ID: <569544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569544
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ente/ente/releases/tag/photos-desktop-v1.7.29

Besides the version and hash bumps, two upstream changes broke the build:

**The web wasm package was split into one workspace per app** (`web/packages/wasm/*`), so the `postPatch` inherited from `ente-web` fails on the missing `packages/wasm/package.json`. ente-desktop now overrides it to patch every per-app package. The new `cast` bindings pin a nightly toolchain, rebuild std with `-Z build-std`, and disable `reference-types`, all to support Chromecast browsers. The photos app only uses them on the sender side, in Electron, so they're built with the stable toolchain and without the Chromecast-only rustflags.

**ML moved from `onnxruntime-node` to a Rust N-API addon** (`rust/bindings/napi/photos`, using `ort` with `load-dynamic` and `api-28`). Upstream builds it with rustup/`--use-napi-cross` and downloads ONNX Runtime 1.28.1 during postinstall (`desktop/scripts/ort.js`). This PR:
- builds the addon with cargo via `napi build`, reusing the vendored workspace deps from the web app;
- fetches the ONNX Runtime build pinned in `ort.js` from `ente/ort-packaging`, using upstream's SHA-256 pins. nixpkgs' `onnxruntime` is 1.27.1, too old for `api-28`;
- stages both into `build/` instead of upstream's `beforeBuild.js` staging, and points `ml-native.ts` at `resourcesDir`;
- adds `$ORIGIN` (onnxruntime loads its execution providers from its own directory) and vulkan-loader (WebGPU EP) to the runpath.

`meta.platforms` is now the four systems with an ONNX Runtime asset. x86_64-darwin is listed but currently fails to evaluate due to the nixpkgs-wide deprecation.

Note for whoever bumps this next: `ortVersion` and its hashes aren't covered by the update script and must follow `desktop/scripts/ort.js`. `ente-web` will hit the same wasm split on its next update.

**Testing**
- Built on x86_64-linux with the source-built `electron_42` (42.11.3), by calling this `package.nix` against the `nixpkgs-unstable` channel revision c9fe7d12cd78d1adcd12dd15e24432dde5b155a0, where that Electron is cached. `electron_42` (42.11.10) at this PR's base wasn't in the binary cache yet. The package also builds at this PR's base with `electron_42 = electron_42-bin`.
- Launched and tested the app by hand on x86_64-linux.
- Loaded the N-API addon with `ELECTRON_RUN_AS_NODE=1` and ran `initOrt` against the bundled `libonnxruntime.so.1.28.1` and `setMlExecutionConfig`; both succeeded.
- Evaluated on x86_64-linux, aarch64-linux, and aarch64-darwin, and verified all four ONNX Runtime hashes.
- **Not** tested: darwin/aarch64 builds, GPU inference.

**AI disclosure:** this change, the commit message, and this description were produced with Claude Code (Claude Opus 5.5), as noted in the commit's `Assisted-by:` trailer. Opened as a draft pending review by the submitter.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569544
base-commit: e3351d85d01c53c6604b17485e7b821a4f75f500
