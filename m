From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust-synapse-compress-state: fix build
Date: Fri, 06 Nov 2026 04:05:16 +0000
Message-ID: <583859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583859
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to fail with

    error: failed to run custom build command for `tikv-jemalloc-sys v0.5.4+5.3.0-patched`

    Caused by:
      process didn't exit successfully: `/build/source/target/release/build/tikv-jemalloc-sys-682bbdb353d327ea/build-script-build` (exit status: 101)
      --- stdout
      TARGET=x86_64-unknown-linux-gnu
      HOST=x86_64-unknown-linux-gnu
      NUM_JOBS=8
      OUT_DIR="/build/source/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-766718f8180d0d65/out"
      BUILD_DIR="/build/source/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-766718f8180d0d65/out/build"
      SRC_DIR="/build/rust-synapse-compress-state-0.1.4-vendor/source-registry-0/tikv-jemalloc-sys-0.5.4+5.3.0-patched"
      cargo:rustc-cfg=prefixed
      cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
      jemalloc override set

      --- stderr

      thread 'main' (1465) panicked at /build/rust-synapse-compress-state-0.1.4-vendor/source-registry-0/tikv-jemalloc-sys-0.5.4+5.3.0-patched/build.rs:106:9:
      Path to `jemalloc` in `JEMALLOC_OVERRIDE=nixpkgs.D2Su/use/system/library/lib/libjemalloc` does not exist
      note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

(fallout from https://github.com/NixOS/nixpkgs/pull/537108)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583859
base-commit: b39b88a7d606f8cdca0943bf5c730fc18dd157ff
