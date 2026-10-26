From: "reo101" <reo101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] waytator: 1.4.0 -> 1.5.1
Date: Mon, 26 Oct 2026 11:54:52 +0000
Message-ID: <579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579192
X-GitHub-Login: reo101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/faetalize/waytator/releases/tag/v1.5.0
https://github.com/faetalize/waytator/releases/tag/v1.5.1

## Things done

Mostly guided by what upstream did to their `nix/package.nix` <https://github.com/faetalize/waytator/compare/v1.4.0...v1.5.1>, but done in steps to validate that we're only adding that is needed.

I've added the new library dependencies in the order of the `pkg-config` errors asking for each one, not sure if that's preferred over just sorting them in some way (they didn't seem sorted beforehand, so yeah).

I've left the new `enableOcr` true by default (I see that most packages with such an argument tend to leave it `false` by default, but we already had this hardcoded, so it's better not to "break" the default, right?).
When `tesseract` is not installed (i.e. `enableOcr = false`), clicking the OCR button in the GUI leads to a window popping up, saying:
```
Tesseract is required for OCR. Install the `tesseract` binary to use this tool.
```
If we decide that defaulting to `false` is fine (smaller derivation and such), then would it be wise to also patch this message to remind the users that that (installing the `tesseract` binary) is achievable by doing a `pkgs.waytator.override { enableOcr = true; }`?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579192
base-commit: 0ff9ca514c3012b3d552a956d59e6ad1e6610d5e
