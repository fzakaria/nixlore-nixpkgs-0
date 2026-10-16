From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] d-seams: 2.10.0 -> 2.11.0, minimage: init at 0.1.4, enable on darwin
Date: Fri, 16 Oct 2026 04:56:33 +0000
Message-ID: <574701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574701
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d-seams 2.11.0 adds the linkcell and minimage Meson subprojects, which the sandbox can't download.

- **minimage: init at 0.1.4** ([homepage](https://lode-org.github.io/minimage/)): a small Rust library with a C ABI for minimum-image distances in periodic parallelepiped cells. d-seams needs it to get distances right in tilted (triclinic) cells: with it disabled, the `generic`, `rdf2d` and `neighbours` tests fail on Linux.
- **d-seams: 2.10.0 -> 2.11.0**, built against the new minimage package. linkcell (a faster neighbour search) stays disabled, like the other optional accelerators.
- **d-seams: enable on darwin**: upstream adds `-D_LIBCPP_DISABLE_AVAILABILITY` on macOS for conda's bundled libc++. Against the system libc++ it makes `libyodaLib` need `std::__hash_memory`, which the system library doesn't export, so every test failed to load. The flag is dropped in `postPatch`: all 67 tests pass on aarch64-darwin.

Changelog: https://github.com/d-SEAMS/seams-core/releases/tag/v2.11.0

Assisted-by: Claude Code (claude-opus-5-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574701
base-commit: 2c80e51f12a6f540416e5d1e1bff85be89a5e603
