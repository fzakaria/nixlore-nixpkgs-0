From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 21 Apr 2026 14:27:21 +0000
Message-ID: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

this is my attempt at iOS cross compilation for nixpkgs. this PR contains some ios-specific changes for packages outside of apple-sdk/compiler-rt as well, since they were required for compiling iOS static/dylib for the project I was testing this with. Happy to split those into separate PRs based on preferences of maintainers here, or if it means getting individual changes in faster.

With this stack i was able to cross compile from `aarch64-darwin` to `x86_64-darwin`, `iphone64` and `iphone64 simulator` targets. it bumps gnu-config to a revision which includes ios*-simulator support to make handling `-simulator` targets more idiomatic

resolves https://github.com/NixOS/nixpkgs/issues/171537 https://github.com/NixOS/nixpkgs/issues/361934

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512100
base-commit: 7eec75305ae0caca1029e99c2ca793657d36782f
