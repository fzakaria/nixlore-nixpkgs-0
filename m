From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: add libxcb to LD_LIBRARY_PATH for the X11 clipboard fallback
Date: Mon, 30 Nov 2026 09:33:03 +0000
Message-ID: <595482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595482
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCode's TUI uses OpenTUI's native clipboard service. On Wayland it needs
`ext_data_control_manager_v1` or `zwlr_data_control_manager_v1`; when the
compositor exposes neither (GNOME/Mutter does not), OpenTUI falls back to X11
and `dlopen`s `libxcb.so.1`.

The wrapper only puts Wayland and `stdenv.cc.cc` on `LD_LIBRARY_PATH`, so that
`dlopen` fails and the clipboard service reports `unsupported`. In the TUI this
shows up as `Clipboard read is not supported on this system` when pasting an
image, and copy-on-select silently writes nothing to the clipboard.

Add `libxcb` to the wrapper's `LD_LIBRARY_PATH` so the X11 fallback works when
XWayland is available.

Upstream context: https://github.com/anomalyco/opencode/issues/61092 and
https://github.com/anomalyco/opencode/issues/66351.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. This change was prepared with AI
  assistance (OpenCode); I reviewed the diff and verified the behaviour manually
  before submitting.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Built on x86_64-linux (`nix build github:MBanucu/nixpkgs/opencode-libxcb-clipboard#opencode`).
Verified manually on x86_64-linux, GNOME 50 (Mutter, Wayland), with the
currently packaged opencode 2.4.1: prepending `libxcb` to `LD_LIBRARY_PATH`
makes Ctrl+V on an image clipboard add the image instead of showing the error,
and copy-on-select writes to the clipboard. Without it, both fail as described.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595482
base-commit: 5abcc90ce16f591c0420ec3c35210ddd8fa5e690
