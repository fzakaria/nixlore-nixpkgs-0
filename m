From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: fix conditional involving warning suppression
Date: Sun, 06 Dec 2026 21:00:15 +0000
Message-ID: <598456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598456
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING is supposed to just avoid a warning, but because of how the conditional was written setting the environment variable caused the `elif` branch to run (which adds `target <default> <machineFlags>`). This fixes the conditional.

Follow-up to 2a23ed26a92c (@risicle @lf-)

## Bug Reproducer

I think the fix here is so easy to understand that just looking at the code is enough, but in case you want a reproducer:
```console
$ echo 'int x;' > t.c
$ clang=$(nix-build -A clang --no-out-link)

$ $clang/bin/clang --target=wasm32-unknown-unknown -c t.c -o t.o; echo "exit $?"
Warning: supplying the --target wasm32-unknown-unknown != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
exit 0

$ NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING=1 $clang/bin/clang --target=wasm32-unknown-unknown -c t.c -o t.o; echo "exit $?"
clang: error: unsupported option '-mtls-dialect=' for target 'wasm32-unknown-unknown'
exit 1

$ NIX_DEBUG=1 NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING=1 $clang/bin/clang --target=wasm32-unknown-unknown -c t.c -o t.o 2>&1 | grep -A4 'extra flags before'
extra flags before to /nix/store/...-clang-21.1.8/bin/clang:
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -target
  x86_64-unknown-linux-gnu
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598456
base-commit: 702d4978e597f3e248d35cdbd1af7fc0925d593b
