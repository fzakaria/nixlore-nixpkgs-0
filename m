From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] minimal-bootstrap: Refactor for gcc-ng
Date: Wed, 17 Jun 2026 10:55:43 +0000
Message-ID: <532618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532618
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split minimal-bootstrap's final gcc into smaller packages to help save on build time, and to unblock easier cross-compilation.

When bootstrapping a `x86_64-unknown-linux-gnu-gcc` from a `x86_64-unknown-linux-musl-gcc`, many internal libraries can be shared between the two. This starts to matter especially for cross-arch bootstrap, where we have to build three gcc's: build->build->build, build->build->host and build->host->host. See #494106.

This also helps eventually avoid a "Frankenstein's GCC" problem: `minimal-bootstrap.gcc-latest` was previously compiled
- with musl's headers as target headers
- with target platform set to `*-gnu`
- and ultimately used to compile glibc.

This caused some flakiness in my earlier efforts to port minimal-bootstrap to aarch64 (see #487398, where I had weird failures with glibc on i686-linux). This PR opens a path to be more honest to the GCC build system about what systems are REALLY being used for build, host and target, without hitting similar breakage.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] i686-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532618
base-commit: fc9baeb069abb6475d0126ea5e39641fb598dd8c
