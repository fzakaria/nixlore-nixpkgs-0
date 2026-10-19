From: "lanovets" <lanovets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rust-paddle-ocr: remove, newbee-ocr: init at 0.2.3
Date: Mon, 19 Oct 2026 08:30:09 +0000
Message-ID: <575881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575881
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces `rust-paddle-ocr` with `newbee-ocr`, the current CLI from the same upstream author.

`rust-paddle-ocr` is broken and abandoned: upstream renamed the project to [`ocr-rs`](https://github.com/zibo-chen/ocr-rs), which is now a library-only crate (`ocr-rs` 2.4.1 on crates.io), and the CLI it shipped (`ocr`, v1.4.2) moved to [`newbee-ocr-cli`](https://github.com/zibo-chen/newbee-ocr-cli), which ships `nbocr`. The old package no longer builds with the current package set and has no reverse dependencies in nixpkgs, so this is a replacement rather than a rename; `rust-paddle-ocr` remains as an alias that throws an evaluation error.

About the package:

- builds `newbee-ocr-cli` 0.2.3 from source with the embedded PP-OCRv6 tiny det/rec models;
- `ocr-rs` is built with `build-mnn-from-source` against a pinned MNN 3.4.1 source (`MNN_SOURCE_DIR`), because its default path downloads a prebuilt MNN from GitHub releases;
- carries one MNN patch: drop the hardcoded `-D__STRICT_ANSI__` (Linux), which now collides with GCC 16's `__GLIBCXX_TYPE_INT_N_0` predefines in `gnu++11` mode and breaks libstdc++'s `std::abs(__int128)` overloads;

Tested with `nixpkgs-review rev HEAD` against current master: 1 package built,
0 failures, 1 package removed. The derivation also runs `nbocr --version` and an
OCR smoke test on a generated image in `installCheckPhase`.

Also adds the maintainer entry for @lanovets (`maintainers/maintainer-list.nix`, as a separate commit), and adds @linsui, the previous `rust-paddle-ocr` maintainer, to `newbee-ocr`'s maintainers at his request.

cc @linsui (maintainer of the removed package)

Packaging assisted by OpenCode (DeepSeek V4.1 Flash), as disclosed in the `Assisted-by:` trailer on the package commits. The derivation and MNN patch were reviewed and the package built and tested before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575881
base-commit: 2ba1e4e7a9c362238b28e20ab321ab0416fe743e
