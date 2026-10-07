From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jsonschema-cli: 0.58.5 -> 0.58.6, use system aws-lc
Date: Wed, 07 Oct 2026 12:34:07 +0000
Message-ID: <571300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571300
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Stranger6667/jsonschema/compare/rust-v0.58.5...rust-v0.58.6

Release: https://github.com/Stranger6667/jsonschema/releases/tag/rust-v0.58.6

jsonschema-cli is listed in https://github.com/NixOS/nixpkgs/issues/570938

AWS_LC_SYS_USE_SYSTEM appears to be available since aws-lc-sys 0.42.0,
so this change should work with jsonschema-cli 0.58.6 or later.

aws-lc-sys version mappings:
0.41.0: https://crates.io/crates/jsonschema-cli/0.58.5/code/Cargo.lock#L138-L148
0.45.0: https://crates.io/crates/jsonschema-cli/0.58.6/code/Cargo.lock#L138-L149

ref: https://github.com/NixOS/nixpkgs/issues/570938#issuecomment-6021751309
```console
# Before
> nix build .#jsonschema-cli && (patchelf --print-needed ./result/bin/jsonschema-cli)
libgcc_s.so.1
libm.so.6
libc.so.6
ld-linux-x86-64.so.2

# After
> nix build .#jsonschema-cli && (patchelf --print-needed ./result/bin/jsonschema-cli)
libcrypto.so
libgcc_s.so.1
libm.so.6
libc.so.6
ld-linux-x86-64.so.2
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571300
base-commit: b912b6be1fea574739e8fd10dcffbbbccdf87f6b
