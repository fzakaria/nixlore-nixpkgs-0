From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] recordly: init at 1.4.0
Date: Sat, 26 Sep 2026 21:09:18 +0000
Message-ID: <567245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567245
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Recordly](https://recordly.dev) is a screen recorder with a built-in editor, a fork of `openscreen` which is already packaged.

Built from source with `buildNpmPackage` and `electron-builder --dir` against the nixpkgs electron, the same way `openscreen` is packaged.

The first commit adds me to the maintainer list.

Built and run on x86_64-linux. aarch64-linux is untested for lack of hardware, but nothing in the package is architecture-specific: `uiohook-napi` ships a linux-arm64 prebuilt alongside the x64 one and `autoPatchelfHook` handles both.

### Notes

- Linux only. The macOS build downloads whisper.cpp during the build, which cannot work without network access in the sandbox, and it compiles Swift ScreenCaptureKit helpers with `swiftc`. I have no macOS hardware to sort that out on.
- `ffmpeg-static` and `ffprobe-static` never unpack their binaries because install scripts are skipped. Recordly falls back to `ffmpeg` and `ffprobe` on PATH, which the wrapper supplies.
- Auto-captions run whisper.cpp. It is not wired in, because it adds roughly a gigabyte of closure and Recordly finds a `whisper-cli` on PATH by itself. Noted in `meta.longDescription`.
- `uiohook-napi` ships N-API prebuilts that `autoPatchelfHook` resolves against X11. They drive the click detection behind auto-zoom.
- The bundled `electron-updater` is switched off through `RECORDLY_DISABLE_AUTO_UPDATES`, as it would try to write to the store.
- `LICENSE.md` is the verbatim AGPLv3 text plus the original MIT notice from OpenScreen. The informal summary at the top adds trademark and attribution conditions, but these are not attached as AGPLv3 section 7 additional terms.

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567245
base-commit: e58d799e4735c44355d86c7f9df726fcf7e0e4eb
