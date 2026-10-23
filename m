From: "kirasok" <kirasok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] default-crate-overrides: aws-lc-sys: link aws-lc via pkg-config
Date: Fri, 23 Oct 2026 06:10:02 +0000
Message-ID: <577681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577681
X-GitHub-Login: kirasok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This PR makes `aws-lc-sys` crate to be linked to nixpkgs version of `aws-lc` when using [`buildRustCrate`][5]
- `aws-lc-sys` [supports][3] discovering system library via `pkg-config`
- Sets env variable [`AWS_LC_SYS_USE_SYSTEM`][1] to `1` to require `aws-lc-sys` to use system library
- Latest `aws-lc-sys` requires `aws-lc` to be [at least v5.7.0][2]. Version in nixpkgs is v5.11.0
- Solves some of [#570938][4] issue

[1]: https://github.com/aws/aws-lc-rs/tree/aws-lc-sys/v0.46.0/aws-lc-sys#:~:text=Use%20AWS%5FLC%5FSYS%5FUSE%5FSYSTEM%20to%20control
[2]: https://github.com/aws/aws-lc-rs/tree/aws-lc-sys/v0.46.0/aws-lc-sys#version-compatibility
[3]: https://github.com/aws/aws-lc-rs/tree/aws-lc-sys/v0.46.0/aws-lc-sys#version-compatibility:~:text=pkg%2Dconfig%20%28Unix%20only%29%20%E2%80%94%20probes
[4]: https://github.com/NixOS/nixpkgs/issues/570938
[5]: https://nixos.org/manual/nixpkgs/stable/#compiling-rust-crates-using-nix-instead-of-cargo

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577681
base-commit: 901c54c08bdc20e00c2b3c73716b97497b1b3c74
