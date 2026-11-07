From: "r0k1s-i" <r0k1s-i@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mygo-music: init at 0.1.21
Date: Sat, 07 Nov 2026 12:53:51 +0000
Message-ID: <584471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584471
X-GitHub-Login: r0k1s-i
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


 Adds MyGo Music (source, AGPL-3.0), a desktop music player for local files, podcasts and plugin sources, built from source at 0.1.21. I'm not affiliated with upstream; I'm adding myself to maintainer-list.nix to maintain the package in nixpkgs.
Notes for review:

- **Runtime libraries.** The app is pure Go (`CGO_ENABLED=0`) on the [MyGo](https://github.com/egoist/mygo) framework, which `dlopen`s GTK, WebKitGTK, libsoup, ALSA/PulseAudio, the tray and keyring libraries at runtime via purego. Nothing links against them, so the wrapper puts them on `LD_LIBRARY_PATH`; the list matches the sonames the upstream binary loads.
- **Podcast captions** download prebuilt sherpa-onnx / onnxruntime at runtime. These need `libstdc++` / `libgcc_s`, hence `stdenv.cc.cc.lib` in the runtime list.
- **Build flags.** `ldflags` and `tags = [ "mygo_noinspector" ]` mirror what upstream's `mygo build` passes for release builds. The update feed/key are not linked in, so the in-app updater stays off.
- **Platforms** are limited to `x86_64-linux` and `aarch64-linux`: MyGo's Linux backend is built only for `linux && (amd64 || arm64)`, and other architectures fall back to a stub that fails at startup.
- **Tests.** Upstream's tests live under `internal/`, so `subPackages` includes `internal/...`; they pass in the sandbox. No `package main` exists there, so only `mygo-music` is installed.

AI disclosure: the package expression was drafted and reviewed with Claude Code (claude-opus-5-5) and Antigravity (gemini-3.8-flash-high), as the `Assisted-by:` trailers say. I reviewed the result myself, and tested the main features on NixOS (x86_64-linux) without finding any issues.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584471
base-commit: 69858d1780a9af8d4bac8837ad491768d5f3dfff
