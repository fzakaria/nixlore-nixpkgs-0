From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trunk: Fix build with GCC 16 by patching libdeflate version
Date: Sat, 03 Oct 2026 21:00:25 +0000
Message-ID: <569964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569964
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/569854

libdeflate 1.25 [fixed](https://github.com/ebiggers/libdeflate/commit/6bb493615b0ef35c98fc4aa4ec04f448788db6a5) the GCC 16 build.

Trunk 0.21.14 is still the latest release and depends on v1.23.1 via `oxipng`:
```
❯ cargo tree -i libdeflate-sys
libdeflate-sys v1.23.1
└── libdeflater v1.23.1
    └── oxipng v9.1.4
        └── trunk v0.21.14 (/home/km/build/trunk)
```
Trunk @ main upgrades to 1.25.2 and builds successfully:
```
❯ cargo tree -i libdeflate-sys
libdeflate-sys v1.25.2
└── libdeflater v1.25.2
    └── oxipng v10.1.1
        └── trunk v0.22.0-beta.2 (/home/km/build/trunk)
```
This patches Trunk's `Cargo.lock` with the result of
```
cargo update -p libdeflate-sys --precise 1.25.2
cargo update -p libdeflater --precise 1.25.2
```
Alternatively, we could update to trunk 0.22.0-rc.1.

`libdeflate-sys` has a cargo feature flag to link the system `libdeflate` from pkg-config, but it is not enabled by oxipng.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569964
base-commit: 190ae7b8fadbd0fdd41ab535fb160a59f451121a
