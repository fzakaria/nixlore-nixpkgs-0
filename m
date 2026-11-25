From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sqlite: fix cross-musl testrunner
Date: Wed, 25 Nov 2026 11:25:53 +0000
Message-ID: <592996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #572337 fixing `sqlite`'s `checkPhase` when cross-compiling with `canExecute` (e.g. `x86_64-linux` to `x86_64-unknown-linux-musl`), rebased onto `staging`:

1. Include #580124 to fix the racy hang / `SQLITE_MISUSE` in `test/notify2.test` instead of excluding it on musl. (Supersedes that pr; if it lands first, the cherry-picked commit can be dropped.)
2. When `!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform && !stdenv.hostPlatform.isStatic`, `test/testrunner_data.tcl` derives `tcldir` from the build `tclsh` (`::tcl::pkgconfig get libdir,install`) and invokes `$SRCDIR/configure` without `--host` or `--with-tclsh`, causing `testfixture` to try linking against build-platform glibc `libtcl`. Patch `test/testrunner_data.tcl` to pass `--host`, target `tcldir`, and build `tclsh`.
3. Export `-z stack-size=2097152` in `preBuild` on musl so multi-threaded debug tests (e.g. `notify2.test`) do not overflow musl's 128 KiB default thread stack.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592996
base-commit: 5bcdcbeb7d7db547d8ebde605282246d50ca05f9
