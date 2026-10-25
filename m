From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/paperless: make tesseract languages explicit to use cached packages
Date: Sun, 25 Oct 2026 18:12:13 +0000
Message-ID: <578929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578929
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `package` option in the `paperless` module uses an apply that overrides `tesseract5.enableLanguages` with the languages from `settings.PAPERLESS_OCR_LANGUAGE` and a default set (eng, equ, osd) which reduces the closure size of an otherwise large tesseract package.

But `PAPERLESS_OCR_LANGUAGE` is also a runtime setting that is used to set expected languages in OCRmyPDF/Tesseract. Setting it in this module has however the side effect of `tesseract`, `ocrmypdf` and `paperless-ngx` not longer matching the packages built by Hydra so they always have to be built locally. This also runs the paperless-ngx test suite which on my machine gets routinely oomkilled with default parallelism settings.

There is no clean way to opt-out of this behavior, afaict only unsetting `PAPERLESS_OCR_LANGUAGE` which changes the runtime behavior, setting `override = _: pkgs.paperless-ngx` or copying the entire module code and using `disabledModules`.

By adding a new option `tesseractLanguages` it is possible to explicitly set the languages included in tesseract, setting to `null` keeps the default package that is also in the cache. The default behavior is the same as the current behavior, only after setting this option, the behavior changes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578929
base-commit: 0a7b5c3679d8cd949cacc7ba01ad3c300adf4f2f
