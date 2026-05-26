From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tana: enable PipeWire audio capture
Date: Tue, 26 May 2026 19:08:00 +0000
Message-ID: <524548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524548
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable Tana voice capture on Linux by wiring its unsupported system-audio fallback to PipeWire via `pw-record`.

Tana already has the IPC/audio plumbing for system audio capture, but its Linux branch returns `denied` and throws “System
audio capture not supported on this platform”. This patch adds a small PipeWire-backed helper and redirects the Linux
fallback to it. It also replaces Electron’s Windows-only `audio: "loopback"` display-media path with frame audio capture.

AI assistance was used to help diagnose and prepare this change; the diff was manually reviewed and locally built.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524548
base-commit: 74e1b5f35ddd6c4f4319b9c5f5f72329ecb83cc9
