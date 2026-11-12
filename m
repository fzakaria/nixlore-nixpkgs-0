From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libesmtp: fix build on darwin, fix CRAM-MD5 plugin loading
Date: Thu, 12 Nov 2026 20:45:21 +0000
Message-ID: <587366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587366
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: https://github.com/NixOS/nixpkgs/issues/584347
Upstream PRs: https://github.com/libesmtp/libESMTP/pull/36 , https://github.com/libesmtp/libESMTP/pull/37

Fixes the libesmtp build on Darwin and a CRAM-MD5 plugin loading bug on all platforms.

  - `strlcpy` was hidden by `_POSIX_C_SOURCE` in the macOS headers → define `_DARWIN_C_SOURCE` (same as `_DEFAULT_SOURCE` on glibc).
  - ld64 doesn't support `--version-script` → export the same public symbols with `-exported_symbol` (71 symbols on both platforms).
  - The SASL plugin loader hardcoded `.so`, but plugins are `.dylib` on Darwin.
  - CRAM-MD5: the loader looks for `sasl-cram-md5`, but meson built `sasl-crammd5`, so it never loaded, on Linux too.

Upstream is unmaintained; the same Darwin issues were identified in the unmerged libesmtp/libESMTP#22 and libesmtp/libESMTP#23.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587366
base-commit: d14a803fc648640bbf4ea8c56a0ca4c8a37c0bc4
