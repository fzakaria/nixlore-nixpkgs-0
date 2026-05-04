From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Mon, 04 May 2026 17:14:01 +0000
Message-ID: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc-wrapper uses response files to pass arguments to the underlying c compiler. The arguments in these files need to be escaped so that the compiler can decode them, even if they contain spaces or other special characters. Currently the cc-wrapper uses `printf %q` to format the arguments. However, the actual formatting depends on the current locale, and, in particular, does not necessarily match what the compiler expects. Especially this fails when LC_ALL=C, which is the case e.g. with rusc. After analyzing how GCC and Clang parse these files, it seems that both of them are unaware of the current locale, and that it is enough to enclose the string in double quotes and escape the backslashes and double quotes.

GCC argument parsing: https://github.com/gcc-mirror/gcc/blob/40f567d9cabc5170ed396025d516b93838f4f141/libiberty/argv.c#L211
Clang argument parsing: https://github.com/llvm/llvm-project/blob/aeb89698843fcf18736eadfe8ab9b327b7a241af/llvm/lib/Support/CommandLine.cpp#L866

Supersedes #226166: Compared to the previous PR, this handles spaces correctly by enclosing each argument in double quotes.

Closes #419771 and #226034

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516579
base-commit: b1f88cb87a5e9ad86b422276970e090fd6bb3871
