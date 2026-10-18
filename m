From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trgui-ng: fix build on darwin
Date: Sun, 18 Oct 2026 19:26:24 +0000
Message-ID: <575722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575722
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very simple fix that Claude generated for me. I do not understand it, but FWIW here is the explanation from Claude:


> On darwin the dependency chain rodio -> cpal -> coreaudio-rs -> coreaudio-sys generates bindings with bindgen at build time, which needs libclang. Nothing in the derivation sets LIBCLANG_PATH, so the build fails:
>
> ```
>  thread 'main' panicked at bindgen-0.72.1/lib.rs:616:27:
>  Unable to find libclang: "couldn't find any valid shared libraries
> matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment
>  variable to a path where one of these files can be found
>  (invalid: [])"
> ```
>
> Add rustPlatform.bindgenHook on darwin, which sets LIBCLANG_PATH and BINDGEN_EXTRA_CLANG_ARGS. The linux derivation is unchanged.

The fix does not touch Linux (I have verified that) and the package now works on Darwin.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Maintainer ping: @ambroisie

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575722
base-commit: 901c54c08bdc20e00c2b3c73716b97497b1b3c74
