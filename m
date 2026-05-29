From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Fri, 29 May 2026 17:06:01 +0000
Message-ID: <525650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silo (github.com/pgsty/minio) is a community-maintained fork of MinIO by the Pigsty (https://pigsty.io) project. Changes from upstream MinIO are minimal. It restores the embedded management console version reference and updates docs/Go module paths. The binary is renamed from minio to silo.

It exists because MinIO Inc. moved features (WebUI, LDAP/OIDC, distributed erasure coding) into their proprietary AIStor product. Silo keeps the fully open-source (AGPLv3) MinIO alive with continued maintenance, binary releases, and security backports. This is essentially a drop-in replacement for anyone who needs the full-featured open-source MinIO.

Because I was not confident in my choice for the version, I reached out in discourse:

https://discourse.nixos.org/t/question-on-silo-pkg-minio-fork/77900

**Update 2026-07-23**

Go toolchain

`pgsty/minio` declares `go 1.26.4` in its `go.mod`, but nixpkgs currently pins `go_1_26` to `1.26.3`. To build with the available toolchain, the `postPatch` step rewrites the directive to `1.26.3`.

If the build fails or pgsty/minio actually requires a 1.26.4-only feature, three workarounds are available:

- **Toolchain auto-switch**: set `GOTOOLCHAIN=go1.26.4+auto` via `prePatch`. Go fetches the matching SDK on first build and caches it. Currently blocked: the Nix sandbox blocks the toolchain download because `buildGoModule` forces `GOPROXY=off` for reproducibility.
- **Build go 1.26.4 from source**: buildGoModule.override { go = go_1_26.overrideAttrs (_: { version = "1.26.4"; src = fetchurl { url = "..."; sha256 = "..."; }); }`. Adds 5–10 minutes per build for the Go toolchain compile.
- **Wait for nixpkgs**: drop the `postPatch` substitute once nixpkgs bumps `go_1_26` past `1.26.4`

If what I added doesn't make sense, please let me now.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/525650
base-commit: ad75f1880642e1a88ad29b0ab8c537d0a0ed93a4
