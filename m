From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kuna: replace upstream tests with an install check
Date: Wed, 28 Oct 2026 08:26:34 +0000
Message-ID: <579966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579966
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has around 9,400 tests, including compiler-dependent round trips and tests that execute bundled x86-64 binaries. The suite [fails or hangs on ARM builders](https://github.com/NixOS/nixpkgs/pull/569190#issuecomment-6461940632), and needs patches and skips even on x86_64. These tests are useful for catching decompiler bugs, but with upstream regularly adding and changing them, I don’t think the extra packaging coverage is worth the upkeep in nixpkgs.

Replace it with a simple compile/decompile/recompile smoke test in `installCheckPhase` that checks the installed CLI, bundled processor specifications, and generated program’s behavior. If this succeeds, probably we have packaged/built kuna correctly.

AI disclosure: This contribution was prepared with OpenAI Codex (GPT-6). I reviewed and tested the resulting changes and take responsibility for them.

---

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. The installed CLI's decompile/recompile smoke test passed.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579966
base-commit: 1960fe394ffbf34b703f142f4c8fe780354256e9
