From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] unsloth-desktop: init at 0.1.804-beta
Date: Fri, 04 Sep 2026 01:10:56 +0000
Message-ID: <559716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559716
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Description

Adds [Unsloth Desktop](https://github.com/unslothai/unsloth) ([homepage](https://unsloth.ai/)), the official desktop application from Unsloth AI for running and fine-tuning open LLMs locally: a chat UI backed by llama.cpp, with fine-tuning via the unsloth Python library. App code is AGPL-3.0.

Packaging notes for reviewers:

- Wraps the upstream `Unsloth-Desktop-Ubuntu.deb` (`dpkg-deb -x`, no patchelf) in a `buildFHSEnv` bubblewrap environment. The payload is a prebuilt Tauri/WebKitGTK binary (`sourceProvenance = binaryNativeCode`).
- `includeClosures = true`: bare `buildFHSEnv` has no default library baseline, and the payload needs the full gtk3/webkitgtk_4_1 dependency closures at runtime.
- Managed runtime, documented in `longDescription`: on first run the app bootstraps its backend in `~/.unsloth/studio` — a uv venv with the `unsloth` PyPI package, PyTorch (CUDA wheels selected by GPU), and prebuilt llama.cpp binaries. These are not part of the package (precedent: steam and other apps with managed runtime).
- `nodejs_24` in `targetPkgs` satisfies the installer's system-node requirement (avoids an isolated node download); `SSL_CERT_FILE` points at `cacert` for the first-run Python tooling; `WEBKIT_DISABLE_DMABUF_RENDERER=1` for WebKitGTK on NVIDIA/Wayland.
- The in-app self-updater cannot replace the read-only store binary; updates happen by rebuilding the package. A `passthru.updateScript` can be added in a follow-up PR.
- x86_64-linux only: upstream Linux releases are amd64-only.
- I have added myself (`parry-97`) to `maintainers/maintainer-list.nix`.

**AI disclosure**: this contribution was prepared with LLM assistance (opencode CLI, model glm-5.3-flash), per the [automation/AI policy]. I reviewed all changes, ran `nixpkgs-review` locally (clean: 1 package built), and verified basic functionality on NixOS with an NVIDIA GPU: first-run install completes, and local-model chat inference runs on the GPU.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559716
base-commit: 61cc950442bb323ed2471ecbc54eb3644fd9b6a6
