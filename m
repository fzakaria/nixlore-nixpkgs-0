From: "wangl-cc" <wangl-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] maa-cli: 0.5.9 -> 0.7.7
Date: Sun, 18 Oct 2026 22:29:04 +0000
Message-ID: <575768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575768
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m one of the maintainers of maa-cli. I investigated the failed automatic updates and fixed the tests upstream to avoid accessing user cache and configuration directories. This updates the package to [0.7.7](https://github.com/MaaAssistantArknights/maa-cli/releases/tag/v0.7.7).

Also, `git` is added to `nativeCheckInputs` for the new tests.

Validation:

- x86_64-linux: sandbox build passed, with 314 unit tests and 3 CLI integration tests passing. Packaged help, version, completion, initialization, and man-page generation also passed with MaaCore 5.24.2.
- aarch64-darwin: build passed without sandboxing, with 313 unit tests and 3 CLI integration tests passing. Packaged command smoke tests also passed using MaaCore 6.20.0 from #575756. The unmodified master build fails in the existing FastDeploy/libc++ dependency before maa-cli compilation; the CLI branch contains no Core changes.
- aarch64-linux: evaluated, not built.

### AI assistance

OpenAI Codex (GPT-6) helped update the package version and hashes, add the test dependency, and run the checks described above.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575768
base-commit: 2ab4354ea411cc1d99db26b4299e9bbcbda79001
