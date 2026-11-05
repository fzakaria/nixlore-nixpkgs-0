From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Thu, 05 Nov 2026 08:40:12 +0000
Message-ID: <583516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Ouster SDK 1.0.1](https://github.com/ouster-lidar/ouster-sdk/releases/tag/v1.0.1), libraries and tools for configuring Ouster lidar sensors and reading, processing, and visualizing their data.

- `ouster-sdk`: C++ libraries and headers, including PCAP/OSF, mapping, and visualization support.
- `python3Packages.ouster-sdk`: Python bindings.
- `ouster-cli`: command-line tools exposed through `toPythonApplication`.

Builds the [public BSD-3-Clause source](https://github.com/ouster-lidar/ouster-sdk/blob/v1.0.1/LICENSE).

Packaging adjustments:

- Build the SDK and Python bindings together on every platform with declared Nix dependencies; install the standalone C++ libraries and headers in one output.
- Apply the C++ build fixes as a patch, covering public perception stub linkage, OpenGL discovery, and repeated Static/Shared `CMake` imports.
- Apply Python build and compatibility fixes as a patch. Adapt `Click` command errors and share `nixpkgs`' `rosbags` for native MCAP reading and ROS2 `.bag` directories; export ROS2 format 8 for older readers.
- Use `nixpkgs`' `nanobind` without Ouster's custom array-error formatter, retaining standard diagnostics; use `Boost` 1.92 for `libtins`' ICL/libc++ compatibility on Darwin.
- Use native `flatc` for cross builds, build Python for configuration, and emulated target Python for stub generation, selected through a `CMake` option.

Current validation on `x86_64-linux`:

- All 68 C++ CTests passed.
- Installed CMake consumers constructed a visualization `Image` with static and shared libraries and passed repeated component discovery in both orders.
- The Python 3.14 library and CLI builds each passed 1,176 tests, with 29 skipped and 75 deselected by upstream's test configuration. No additional tests are disabled by the package expressions.
- Python/CLI version checks, `nixfmt --check`, and `git diff --check` passed.

Strict metadata evaluation passes for the SDK, CLI, and Python 3.13/3.14 packages on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`, plus `x86_64-linux` → `aarch64-linux` cross compilation. A full cross build remains unverified.

Reproduce the current Linux package builds and passthru tests:
```sh
nix build --no-link \
  .#ouster-sdk .#ouster-cli .#python3Packages.ouster-sdk \
  .#ouster-sdk.tests.consumer \
  .#ouster-cli.tests.version .#python3Packages.ouster-sdk.tests.version
```
`ouster-cli` successfully replayed and visualized the upstream [OSF sample](https://github.com/ouster-lidar/ouster-sdk/blob/v1.0.1/tests/osfs/OS-1-128_v2.3.0_1024x10_lb_n3.osf) on `x86_64-linux` and `aarch64-darwin`:
```sh
nix run .#ouster-cli -- source OS-1-128_v2.3.0_1024x10_lb_n3.osf viz
```
Also tested on native `aarch64-linux` hardware.

Assisted by Codex (GPT-6) with packaging, validation scripts, and this description.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] `x86_64-linux`
  - [x] `aarch64-linux`
  - [x] `aarch64-darwin`
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583516
base-commit: c31d1ef9ee40c3309858ba9b8b01298447612599
