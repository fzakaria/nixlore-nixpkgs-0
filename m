From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Fri, 06 Nov 2026 17:34:54 +0000
Message-ID: <584104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements the equivalent of Nix's wrapper scripts for `gcc`, `ld` etc. for the case of libgccjit.

This has to be different to `gcc`, `ld` etc. because with libgccjit there is no executable involved.  So we can't interpose a shell script, and have to do something else.

Without this change, libgccjit can't be used out of the box.  Every client has to pass the same set of `-B` options through `gcc_jit_context_add_driver_option`.  For nixpkg's Emacs (the only non-experimental user of libgccjit), this is done by patching the `-B` into one of Emacs's core Lisp libraries.  The approach taken in this PR is much cleaner.

I understand the problem that is being solved here and I wrote this PR text myself.  The commits including their comments are LLM-generated because I'm not fluent in the Nix language.  For testing, ISTM the fact that the Emacs derivation still builds and works is sufficient.

CC @jian-lin for review of the Emacs side of this.

## Things done

I've ticked things done and also ticked things I know aren't applicable.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [X] Module update: when the change is significant.

Instead of running `nixpkgs-review`, my LLM says "before/after drv comparison shows stdenv.cc.cc and gcc-wrapper unchanged on x86_64-linux, with libgccjit and the Emacs variants changing as intended".

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/testoia

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584104
base-commit: d6e65a53868c6a1abaced281f9146c35ced6c990
