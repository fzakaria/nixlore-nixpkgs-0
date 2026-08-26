From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] siyuan: 3.7.3 -> 3.8.2
Date: Wed, 26 Aug 2026 02:49:33 +0000
Message-ID: <556604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556604
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates SiYuan from 3.7.3 to 3.8.2, fixing the publish-mode access-control and information-disclosure issues tracked in #552150 (CVE-2026-72788, CVE-2026-72790, CVE-2026-72793, CVE-2026-72801, CVE-2026-72807, and CVE-2026-72809).

v3.8.0 and v3.8.1 were never merged; this goes straight from 3.7.3 to 3.8.2 (3.8.2 was released while this PR was still open).

Changelog: https://github.com/siyuan-note/siyuan/releases/tag/v3.8.2

## What changed since 3.7.3

- Handle upstream pandoc changes in 3.8.x: the electron-builder afterPack hook now requires a packaged pandoc.zip, and the kernel additionally needs the pandoc-resources directory (docx template + lua color filter). The package therefore no longer removes the whole pandoc/ directory; instead it rebuilds pandoc-linux-{amd64,arm64}.zip from the Nix pandoc binary and keeps pandoc-resources, while the kernel continues to use the Nix pandoc directly via set-pandoc-path.patch.
- Adapt set-pandoc-path.patch to the new InitPandoc(customPandocBinPath) API introduced in 3.8.x.
- Enable sqlcipher support (encrypted notebooks) by adding the sqlcipher build tag and enabling CGO, matching upstream Dockerfile build flags.
- Skip kernel tests during main build (doCheck = false) and add them as passthru.tests.kernel, as upstream tests make assumptions that do not hold in the Nix sandbox.
- Expose the kernel derivation via passthru.kernel, which fixes the existing --subpackage=kernel flag in the updateScript (previously nix-update could not evaluate siyuan.kernel).

Reference: https://github.com/mtul0729/siyuan-nix

fixes #552150

Supersedes #552595

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556604
base-commit: f8fdefcdeafe56d58eeea808f7762cbb5d1ab124
