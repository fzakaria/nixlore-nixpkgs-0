From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Sun, 05 Jul 2026 10:41:47 +0000
Message-ID: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix from SDL PR [#15938](https://github.com/libsdl-org/SDL/pull/15938).

The `testprocess` test assumes `SDL_CreateProcess` reports a missing executable synchronously.  On aarch64 QEMU-user under the Nix sandbox the function can instead spawn the process and report the failure through `SDL_WaitProcess` with a non-zero exit code.  The patch handles both paths so the test passes everywhere.

Co-authored by AI: DeepSeek v4 Flash

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### Reproduction

Cross-compile SDL3 for aarch64 and run its full test suite:
```bash
nix build 'nixpkgs#pkgsCross.aarch64-multiplatform.sdl3' --no-link
```
Before the patch the `testprocess` test fails with `SDL_CreateProcess() should have failed`.  After the patch it passes:
```
      Start 23: testprocess
16/25 Test #23: testprocess .............. Passed    1.74 sec
100% tests passed, 0 tests failed out of 25
```
No test exclusions or `-E` ctest filters are needed — all 25 tests run and pass.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538641
base-commit: fee9080b630409b7cc790206e5412e243c4287b3
