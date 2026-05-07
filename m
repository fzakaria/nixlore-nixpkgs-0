From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crosvm: enable gfxstream cargo feature
Date: Thu, 07 May 2026 04:10:42 +0000
Message-ID: <517528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517528
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Enables the `gfxstream` cargo feature on `crosvm` alongside the existing `virgl_renderer`. This wires the rutabaga gfxstream backend into the binary, so VMs can use the `gfxstream` context type — needed for guest Vulkan via `RUTABAGA_CAPSET_GFXSTREAM_VULKAN`. The `virgl_renderer` backend (OpenGL/GLES) remains enabled.

The pkg-config dependencies rutabaga's `build.rs` probes — `gfxstream_backend` and `aemu_base`/`aemu_host_common`/`aemu_logging`/`aemu_snapshot` — are already packaged in nixpkgs (`pkgs/by-name/gf/gfxstream/` and `pkgs/by-name/ae/aemu/`, both at `0.1.2`, both maintained by @qyliss). This change just adds them to `buildInputs` and appends `"gfxstream"` to `buildFeatures`.

Verified locally:

- `nix build .#crosvm` succeeds; cargo tests pass
- `ldd $out/bin/crosvm` shows `libgfxstream_backend.so.0` linked alongside `libvirglrenderer.so.1`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  **Validation status at the current head:** never established. The cited `nixpkgs-review-gha` run [36113654668](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113654668) concluded `failure` — remote evaluation could not retrieve the expired NixOS/nixpkgs CI artifact (HTTP 410) — and `--eval local` re-dispatches were cancelled by a runner shutdown signal before `nixpkgs-review` produced a report. This PR is being closed without current-head validation; see the closing comment.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [ ] Follows the [automation/AI policy].

> **Disclosure:** this description was rewritten with AI assistance (tool: OpenCode, model: MiMo) to restore the repository PR template. Checklist items are checked only where verified evidence supports them. The `automation/AI policy` item is deliberately left unchecked because this branch carries no `Assisted-by:` trailer, and adding one requires rewriting history.

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517528
base-commit: 68a8af93ff4297686cb68880845e61e5e2e41d92
