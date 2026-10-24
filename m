From: "ClemensB" <ClemensB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre: fix JPEG-XR image decoding
Date: Sat, 24 Oct 2026 16:16:28 +0000
Message-ID: <578369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578369
X-GitHub-Login: ClemensB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calibre decodes JPEG-XR images by running `JxrDecApp` and loading the TIFF it writes through Qt ([`load_jxr_data`](https://github.com/kovidgoyal/calibre/blob/master/src/calibre/utils/img.py)). nixpkgs' calibre had neither the binary nor Qt's TIFF plugin, so decoding failed with `FileNotFoundError: 'JxrDecApp'`. Calibre's official Linux build ships both ([bypy](https://github.com/kovidgoyal/calibre/blob/master/bypy/linux/__main__.py) bundles `JxrDecApp`; `bypy/sources.json` lists jxrlib and qt-imageformats).

I ran into this with Kindle KFX books, which keep their images as JPEG-XR. calibre can't read KFX on its own; the third-party KFX Input plugin adds it, and it calls calibre's decoder for those images. Without the decoder, the plugin falls back to a pure-Python one, and a book with a few hundred images took hours to convert. With both pieces in place it took 17 s.

Changes:

- `jxrlib` on the wrapper's `PATH`, `qt6.qtimageformats` in `buildInputs`.
- `qtimageformats` also brings the webp plugin. With it, `test_cyoa_epub_images` passes, so its exclusion is dropped. The install check puts the plugin on `QT_PLUGIN_PATH`, because the plugin path otherwise only comes from the wrapper.
- `test_qt` now passes its image-format and imaging checks, `JxrDecApp -h` included. It still fails later, because the sandbox has 4 fonts and its headless-QPA check wants at least 5, so it stays excluded and its comment now gives that reason.

Tested:

- `calibre-debug -c 'load_jxr_data(...)'` on a JPEG-XR file encoded with jxrlib's `JxrEncApp`. Before: `FileNotFoundError`. After: it decodes, and the pixel values match the source.
- The main executable starts (`calibre`, with an empty library), and `ebook-convert` converts an image-heavy KFX book (through the KFX Input plugin; the book has `yj_jpegxr_sd`, 691 images) in 20 s.
- `calibre-debug --test-build` with `SKIP_SPEECH_TESTS=1`. Before: `test_qt` fails, webp is missing. After: it passes. The other failures are the same before and after (7z, psutil, speech-dispatcher, unrar; none are part of this package's install check).
- `nixpkgs-review rev HEAD` on x86_64-linux: calibre, calibre-no-speech, convertx and unbook build.
- `nixosTests.calibre-web` and `nixosTests.calibre-server` pass, except `calibre-server.basicAuth`. That one fails the same way on unmodified master (`curl --fail /` succeeds) and is fixed by #560965.

This PR was prepared with Claude Code (Claude Opus 5.5). I reviewed the diff and the test results above.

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578369
base-commit: 48526c34d64d9c42559a1939a69da7bc44f55392
