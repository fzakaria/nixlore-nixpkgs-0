From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electron: add libva and libkrb5 to the runtime path
Date: Sat, 03 Oct 2026 10:11:49 +0000
Message-ID: <569737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569737
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source-built Electron reuses Chromium's unwrapped build but not its browser wrapper. The runtime therefore cannot find `libva.so.2` and `libva-drm.so.2` for VA-API, or `libgssapi_krb5.so.2` for HTTP Negotiate authentication, when loading them by name.

Add libva and libkrb5 to Electron's existing postFixup runtime path. Chromium's wrapper already supplies both. This makes the libraries available without changing applications' GPU flags or integrated-authentication policies.

Evaluated electron_42, electron_43 and electron_44. With cached Electron 42.11.3, supplying libva changed H.264 decoder selection from FFmpegVideoDecoder to VaapiVideoDecoder; a local Negotiate challenge confirmed GSSAPI library loading. Signal Desktop 8.26.0, using Electron 43.6.0, also fails to load libva at startup and loads both VA-API libraries when supplied.

Remove Bilibili’s redundant libva wrapper path in a separate cleanup commit, retaining its video-decoding feature flags.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI-assisted investigation and review.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569737
base-commit: 9d6f93faa3b0f51e7556db954c9828c2d03bbc8b
