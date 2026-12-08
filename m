From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] theme-forge-nebular-fusion: init at 0.8.0
Date: Tue, 08 Dec 2026 21:20:22 +0000
Message-ID: <599573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599573
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> Draft. Depends on #564975, which adds the three Theme Forge CLI packages this app is built from. Until that merges, this PR also shows its four commits. Only the last commit, `theme-forge-nebular-fusion: init at 0.8.0`, belongs to this PR. I'll rebase onto `master` and mark it ready once #564975 is merged.

Adds [Theme Forge Nebular Fusion](https://github.com/Knowledge-Forge-AI/theme-forge-nebular-fusion) 0.8.0. It is a Tauri 2 desktop workbench for reviewing Theme Forge candidate evidence. This is the desktop app that was split out of #564975 so it could be built from source.

It is built from the `v0.8.0` tag with `rustPlatform.buildRustPackage`, `cargo-tauri.hook` and `npmHooks.npmConfigHook`:

- The app's bundled tools come from the nixpkgs packages rather than upstream's packed tarballs:
  - the `tfsb-studio-service` sidecar and its payload come from `theme-forge-stellar-burst`, with its source-built native addon;
  - the Loom and Solar Sail payloads come from `theme-forge-stellar-loom` and `theme-forge-solar-sail`.

  `postPatch` deletes the tag's `authenticated-inputs/` directory so none of those tarballs reach the build.
- The sidecar runtime is nixpkgs' `nodejs_22`.
- Resources are prepared with upstream's own `nix-source` build route: `tools/create-build-inputs.mjs`, `prepareAppResources` and `tools/sidecar-verify.mjs`. The `observations.mjs` helper describes the build inputs to that route.

Points for review:

- **Patched Node pin.** Upstream pins the official Node.js 22.23.4 binary as the embedded runtime. `postPatch` rebinds that identity (version, V8, executable SHA-256 and size) to the `nodejs_22` used for the build. Upstream accepting the build's own Node in `nix-source` mode would remove this patch; requested in Knowledge-Forge-AI/theme-forge-nebular-fusion#22.
- **Bytes kept as built.** The app checks the sidecar runtime and every payload file against SHA-256 digests compiled into the binary, so the package sets `dontStrip`, `dontPatchELF`, `dontPatchShebangs` and `dontWrapGApps`. On Linux only the GUI executable is wrapped.
- **Prebuilt npm build tools.** The frontend and the bundled documentation preview use their npm dependencies' prebuilt native bindings (rolldown, esbuild, Pagefind) at build time.

`passthru.tests.smoke` checks that the packaged sidecar runtime and all 350 payload files still match the app's manifest. It then starts the sidecar exactly as the app does: same command line, working directory and cleared environment. Finally it runs a protocol 1.2 JSON-RPC initialize/shutdown with the same checks as the app's supervisor. The GUI itself is not exercised by the test. I checked it by hand on aarch64-darwin. `tfnf` opens the main window. In the Diagnostics panel, **Start sidecar** reaches `ready` with artifact verification `verified` against the packaged manifest digest, protocol 1.2 and server 0.1.0.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Both Linux systems were built natively on GitHub-hosted runners (`ubuntu-24.04` and `ubuntu-24.04-arm`) with `sandbox = true` at 973cb2edb, including `passthru.tests.smoke` ([run 48166228329](https://github.com/Knowledge-Forge-AI/theme-forge-packages/actions/runs/48166228329)). The GUI was not launched on Linux; those runners are headless. aarch64-darwin was built locally.

## Automation disclosure

This package was prepared with LLM assistance, recorded in the commit's `Assisted-by:` trailer. I reviewed the changes and the build/test results and take responsibility for the contribution.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/599573
base-commit: 27aaf0097b95baddb9a204cd1f8b53a1146b5f10
