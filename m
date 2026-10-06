From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libuv: skip sizeof test on musl
Date: Tue, 06 Oct 2026 16:07:47 +0000
Message-ID: <570930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570930
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libuv 1.53.0 bump (#567464) broke `pkgsMusl.libuv` in checkPhase. That also breaks anything on musl whose build needs cmake, including the `pkgsMusl.pkgsLLVM` toolchain.

1.53.0 added `test/test-sizeof.c` (libuv/libuv#5139), which checks every public struct against hard-coded sizes. The table for Linux is chosen only by architecture and was recorded against glibc, so it fails on musl:

- **x86_64-musl:** ``sizeof(uv_getnameinfo_t) == (1320)` (544 == 1320)``. `uv_getnameinfo_t` holds `char host[NI_MAXHOST]`. That is 1025 bytes on glibc but 255 on musl, which with padding makes a 776-byte gap. Every other checked size matches glibc on x86_64.
- **aarch64-musl:** the test aborts earlier, with ``sizeof(uv_loop_t) == (856)` (848 == 856)``. musl's `pthread_mutex_t` is 40 bytes on 64-bit targets, while the aarch64 table expects glibc's 48. I checked this by running the cross-compiled test runner under qemu-user; the same test passes for aarch64-gnu.

So correcting the one getnameinfo number would not be enough. This PR skips `sizeof` on musl the same way the package already skips other platform-specific failures. glibc keeps running the test and is not rebuilt.

Skipping the test hides nothing it could catch, but the getnameinfo difference does point at a real upstream problem. 

musl's `netdb.h` only defines `NI_MAXHOST` when `_GNU_SOURCE` or `_BSD_SOURCE` is in effect, and `uv/unix.h` falls back to 1025 otherwise. libuv itself is built with musl's default feature macros (255). A program compiled with, for example, `-D_POSIX_C_SOURCE=200809L` sees a 1320-byte `uv_getnameinfo_t`, with `req->service` and `req->retcode` at other offsets, and reads garbage from them after a synchronous `uv_getnameinfo()`. Building everything from source does not avoid this. glibc is unaffected because its `NI_MAXHOST` matches the fallback. The `sizeof` test is compiled with libuv's own flags, so it cannot detect this on any libc.

This PR was LLM assisted.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570930
base-commit: 4d956f62f6c9fb82f4cfaa197f90a2637cd56196
