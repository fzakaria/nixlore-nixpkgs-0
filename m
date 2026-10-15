From: "junknewera" <junknewera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: disable PIE for static builds
Date: Thu, 15 Oct 2026 23:12:07 +0000
Message-ID: <574640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574640
X-GitHub-Login: junknewera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux, `pkgsStatic.qemu-user` builds, but every binary segfaults immediately, even `qemu-x86_64 --version`:

```
Program received signal SIGSEGV, Segmentation fault.
0x0000fffff7bebf34 in __init_libc ()
#1  0x0000fffff7bec1a0 in __libc_start_main ()
```

QEMU links with `-static-pie` (`QEMU_LDFLAGS: -static-pie ...` in the configure summary), and the static stdenv adds `-static` through `NIX_CFLAGS_LINK`. With both flags, gcc picks `crt1.o` instead of `rcrt1.o`, so the self-relocation code (`_dlstart`) isn't linked in and the PIE runs unrelocated.

The x86_64-linux build on Hydra is already a plain static executable (`file` says "statically linked", not "static-pie linked"), so passing `--disable-pie` for static builds makes aarch64 match it. Only `pkgsStatic` is affected; regular `qemu` derivations don't change.

Tested on aarch64-linux (ThinkPad X13s) with the patched `qemu-x86_64`: `--version`, a dynamically linked x86_64 `hello` (PIE), and a static non-PIE Go binary (which loads at 0x400000 like qemu itself) all run fine.

`boot.binfmt.preferStaticEmulators = true` uses this, so it is currently broken on aarch64 hosts.

I used Claude Code (Claude Opus 5.5) to debug this and draft the commit and this description; I reviewed and tested the change myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574640
base-commit: e78e82ac171756c699b9745e4a6b7abe5a8dcbae
