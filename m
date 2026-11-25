From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: enable structuredAttrs, strictDeps
Date: Wed, 25 Nov 2026 11:36:51 +0000
Message-ID: <593007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593007
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables in bash are not allowed to contain dashes in their names. This causes the build to fail with
```
/nix/store/s4lixbws4j09x75i9zy6jbgg97z7c50d-stdenv-linux/setup: line 586: declare: `CXX_x86_64-unknown-linux-gnu=/nix/store/gqd08cr1ifcjw59ymdwddpf3vn33wz98-clang-wrapper-19.1.7/bin/c++': not a valid identifier
```
if structuredAttrs are enabled.

These variables are used by the `cc` crate which [supports aliases](https://docs.rs/cc/1.11.3/cc/#:~:text=%3Cvar%3E%5F%3Ctarget%5Fwith%5Funderscores%3E%20%2D%20for%20example%2C%20CC%5Fx86%5F64%5Funknown%5Flinux%5Fgnu%20or%20CC%5Fthumbv8m%5Fmain%5Fnone%5Feabi%20%28both%20dashes%20and%20periods%20are%20replaced) with dashes replaced with underscores, so this sets them instead.

For the adapter commit, the adapter binary switches the position of two symbols (in it's own derivation and copied into the extension), no changes in CA hashes from each commit to it's parent otherwise

Prep for https://github.com/NixOS/nixpkgs/pull/575297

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
GitHub: https://github.com/NixOS/nixpkgs/pull/593007
base-commit: 5556d588303656d0a5db46c0e544bd8b9b6f86ac
