From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper,bintools-wrapper: quote response files correctly
Date: Mon, 07 Dec 2026 19:38:02 +0000
Message-ID: <598900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598900
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue

Using the nixpkgs wrapper script makes it impossible to compile C source files that have invalid UTF-8 or embedded control characters in the filename. This is because the wrapper script ends up passing the filename through `printf '%q'`, which will quote the filename using the Bash-specific `$'...'` quoting mechanism. Compilers like clang will then treat `$'caf\xe9.c'` as `$caf351.c` and complain about a missing file.

I ran into this issue when trying to run a linker's tests using nix: the tests included files with invalid UTF-8 which were failing because of this quoting issue.

## Reproducer

```console
$ clang=$(nix-build --no-out-link -A clang)
$ echo 'int x;' > "$(printf 'caf\xe9.c')"
$ $clang/bin/clang -c "$(printf 'caf\xe9.c')"; echo "exit code: $?"
clang: error: no such file or directory: '$caf351.c'
clang: error: no input files
exit code: 1
$ NIX_CC_USE_RESPONSE_FILE=0 $clang/bin/clang -c "$(printf 'caf\xe9.c')"; echo "exit code: $?"
exit code 0
```

## This PR

Previously the wrappers would write response files using 'printf %q', but that is meant for shell quoting: it would generate `$'...'` for control characters and invalid UTF-8. This string format isn't implemented by most compilers.

Instead, just double-quote the arguments (escaping backslash and double-quote). GCC, binutils/libiberty, LLVM, ld64 all understand that.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598900
base-commit: 6ff38d7691af846afac42560211eac19a88ae251
