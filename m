From: "imTHAI" <imTHAI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zeron: init at 0.2.107
Date: Fri, 09 Oct 2026 15:22:02 +0000
Message-ID: <572163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572163
X-GitHub-Login: imTHAI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Zeron](https://github.com/zeronsh/zeron), a native control plane for coding agents (Claude Code, Codex, Cursor, Devin...). Rust/gpui desktop app with a headless engine, MIT licensed.

Supersedes #569703, which was closed for not following the PR template. Same derivation, rebased on current master and bumped to 0.2.107.

Notes on the derivation:
- The in-app updater is forced into its "unmanaged" (report-only) mode, since it would otherwise try to replace the binary or `.app` bundle in the store.
- On-device dictation uses `ort` linked against nixpkgs' `onnxruntime` (`ORT_LIB_LOCATION` + `ORT_PREFER_DYNAMIC_LINK`), instead of the prebuilt binaries ort-sys downloads.
- Linux: Vulkan, Wayland and xkbcommon are added to the rpath since gpui/wgpu dlopen them.
- Darwin: builds a `.app` bundle (Info.plist and icns from upstream sources), linked with lld like zed-editor.

Depends on #569116: zeron's `ort` needs the onnxruntime 1.28+ C API, nixpkgs currently ships 1.27.1. With 1.27.1 the package builds but dictation fails at runtime, so this stays a draft until that lands.

Known limitation on NixOS: Zeron's in-app "Install" buttons for agents run the vendors' generic installers (e.g. `curl -fsSL https://claude.ai/install.sh | bash`), which download binaries NixOS can't run. Installing the agents through Nix (`claude-code`, `codex`, ...) works, Zeron picks them up from `PATH`. A `zeron.fhs` variant built with `buildFHSEnv` (like `zed-editor.fhs`) could make the in-app installers work; I left it out to keep this PR small.

AI disclosure: this PR (derivation, commit messages and this description) was prepared with Claude Code (Claude Opus 5.5), see the `Assisted-by:` trailers on both commits. I reviewed the changes and tested the package myself.

Testing for 0.2.107:
- aarch64-darwin: `nixpkgs-review wip` builds `zeron`. The app runs (agent conversations), and with the onnxruntime from #569116 swapped in, dictation works too.
- x86_64-linux: built on a NixOS VM, `zeron --version` passes.
- aarch64-linux: built on GitHub's `ubuntu-24.04-arm` runner from the same `package.nix`, against nixos-unstable plus the onnxruntime from #569116 (https://github.com/imTHAI/zeron-nix).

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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572163
base-commit: edaa3a676ddadd6a71e5551a08dc3913bd7b8028
