From: "marcg03" <marcg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pdf2image: patch remaining poppler_path defaults
Date: Tue, 15 Sep 2026 15:44:16 +0000
Message-ID: <563612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563612
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing substituteInPlace was not matching all instances where the `poppler_path` argument appeared.

This affects the signatures of `pdfinfo_from_path`, `pdfinfo_from_bytes`, `_get_command_path` and `_get_poppler_version`.

To see the issue in action you can run:
```
nix-shell -p 'python3.withPackages (ps: [ ps.pdf2image ])' --run \
  'python -c "from pdf2image import pdfinfo_from_path; pdfinfo_from_path(\"/dev/null\")"'
```
This will throw a `pdf2image.exceptions.PDFInfoNotInstalledError: Unable to get page count. Is poppler installed and in PATH?`.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `35e6d50e257bea832c276b0bf3f5d78b627eb1f9`

---
### `x86_64-linux`

  ✅ 9 packages built:

- python313Packages.pdf2image
- inventree
- python313Packages.layoutparser
- python314Packages.pdf2image
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.unstructured-inference
- unstructured-api
- paperless-ngx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563612
base-commit: c47416502780f6590c3fed4c71f791f6458f1db4
