From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbsd: fix explicit_bzero test on musl
Date: Fri, 02 Oct 2026 16:58:41 +0000
Message-ID: <569508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569508
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the `explicit_bzero` test when libbsd is built against musl on Linux.

musl defines `SIGSTKSZ` as 8192 bytes, while the running kernel on affected systems can report a larger minimum signal stack size through `_SC_MINSIGSTKSZ`. This causes the test's alternate stack to be rejected by `sigaltstack()` with `ENOMEM`.

Use `sysconf(_SC_SIGSTKSZ)` when available, matching the runtime-dependent behavior already used by recent glibc versions. Keep `SIGSTKSZ` as the fallback for platforms without `_SC_SIGSTKSZ`. Production libbsd code is unchanged.

This also restores musl-static builds of reverse dependencies such as `shadow` and `fuse`.

AI disclosure: TraeCode using GPT-5 assisted with debugging, implementation, testing, and drafting this pull request. I reviewed and verified the resulting changes and text before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of the affected `fuse` binary files.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional validation:

- x86_64 musl-static libbsd: 28/28 tests pass.
- Native x86_64 glibc libbsd: 29/29 tests pass.
- x86_64 musl-static `shadow` and `fuse`: build successfully with libbsd enabled.
- aarch64 musl-static `libbsd`, `shadow`, and `fuse`: cross-build successfully; target tests are skipped because they cannot run on the x86_64 build platform.
- `fusermount --version` and `mount.fuse --help`: pass.
- The resulting fuse executables are statically linked.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569508
base-commit: ef8e5702e1db4cfa866549f520e8ee384c3b3fbe
