From: "brohamgoham" <brohamgoham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] grok-bot: init at 0.66.0
Date: Mon, 14 Sep 2026 22:31:39 +0000
Message-ID: <563360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563360
X-GitHub-Login: brohamgoham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Grok Bot](https://x.ai/bot) 0.66.0, the current stable release in the official Linux update feed, using the x64 and ARM64 Debian artifacts and nixpkgs Electron 42. Includes desktop integration, `sand`/`grokbot` URI handlers, an update script, and brohamgoham as maintainer.

This builds on Dreaming-Codes' recipe in #558990; their original work is credited in the package commit. It overlaps that open draft PR. I previously offered the version update through https://github.com/Dreaming-Codes/nixpkgs/pull/1 and am submitting this current, tested package directly so I can maintain the contribution through review. I am happy to consolidate with #558990 if reviewers prefer.

The newer Debian desktop entry uses `Exec=grok-bot %U`. The recipe replaces that command with the absolute Nix wrapper path while preserving URL arguments.

Validation for 0.66.0:

- Fetched the official x86_64 and aarch64 update feeds. Both report 0.66.0 and build `12fb477da4023dc110998df181ec150d29c355f2`.
- Independently fetched both Debian artifacts, pinned their hashes, and verified Debian control metadata: package `grok-bot`, version `0.66.0`, and their expected architectures.
- Built the exact updated local recipe on x86_64-linux with Nix sandboxing and the package's declared unfree license enabled; auto-patchelf resolved all native dependencies.
- The prior commit received a successful x86_64-linux `nixpkgs-review` build and an approval from ZariTen. nixpkgs CI will rerun against this version bump.

ARM64 execution, fresh browser-login callbacks, and authenticated agent interaction remain untested. The contributor reports that the installed NixOS package is visible in Rofi; this is not claimed as a full authenticated 0.66.0 test.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on the prior package commit; CI will rerun for 0.66.0.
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
[nixpkgs-review]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563360
base-commit: 22b400a7da82111bb519ad6eb08559980532f0d0
