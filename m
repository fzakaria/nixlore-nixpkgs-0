From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire: 1.6.9 -> 1.6.11
Date: Thu, 29 Oct 2026 15:43:02 +0000
Message-ID: <580560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580560
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
Update `pipewire` from 1.6.9 to 1.6.11.

- **Diff:** https://gitlab.freedesktop.org/pipewire/pipewire/-/compare/1.6.9...1.6.11
- **Changelog 1.6.10:** https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/1.6.10
- **Changelog 1.6.11:** https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/1.6.11

### Motivation / Bug Fix Note
In PipeWire 1.6.9, `module-x11-bell` causes an immediate SIGSEGV / core-dump whenever an X11 I/O error occurs (`x11_io_error_exit_handler` non-idempotently dereferencing NULL `impl->source` in `loop_destroy_source`):
```
pipewire: mod.x11-bell: X11 display (:0) has encountered a fatal I/O error
kernel: pipewire: segfault at 30 ip ... in libspa-support.so
```

On Wayland compositors utilizing lazy Xwayland (such as wlroots-based compositors where Xwayland exits when idle or when the last X11 client closes), this crashes the entire `pipewire` and `pipewire-pulse` daemon. Consequently, active audio clients like browsers (Chromium/Brave) and Electron apps (Discord/Equibop) lose their pulse audio context and drop all input/output audio devices.

This release includes upstream commit [`c2fec6c0`](https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/c2fec6c037a191d535319f99d7720232d03f315b) (*"module-x11-bell: make the X11 I/O error handler idempotent"*), which resolves this crash during X11/Xwayland teardown.

---

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580560
base-commit: d72b16d71a2b5e463fc3c93faf20a30469246d6d
