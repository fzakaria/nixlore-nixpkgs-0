From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] buildGoModule: force common system libs
Date: Wed, 25 Nov 2026 05:03:17 +0000
Message-ID: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Very similar in ideals to https://github.com/NixOS/nixpkgs/pull/537108/ , we try to devendor common libraries in the Go ecosystem and use the version in Nixpkgs. This is done for various security and SBOM reasons.

This PR adds a set of default tags to all go builds (not unlike adding environment variables in the Rust PR) that will force certain go libraries to use the C counterpart in Nixpkgs instead of vendoring its own version. If the library is not correctly added to the derivation's inputs, the build will fail. To fix builds of various failures:

- `zstd`: `pkg-config` to `nativeBuildInputs` and `zstd` to `buildInputs`
- `sqlite`: add `sqlite` to `buildInputs`
- `duckdb`: add `duckdb` to `buildInputs`

The result is that the Nixpkgs versions of these libraries are linked into the final binary:
```
	linux-vdso.so.1 (0x000074f6873f5000)
	libzstd.so.1 => /nix/store/k9j95q6b9888dhfj4ymxxjh2m3ibdsyp-zstd-1.5.7/lib/libzstd.so.1 (0x000074f687316000)
	libresolv.so.2 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libresolv.so.2 (0x000074f687303000)
	libsqlite3.so => /nix/store/ylydwkhiq08ipqmw3xwdd6zivd9vbr7p-sqlite-3.54.0/lib/libsqlite3.so (0x000074f68714d000)
	libdl.so.2 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libdl.so.2 (0x000074f687148000)
	libpthread.so.0 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libpthread.so.0 (0x000074f687141000)
	libc.so.6 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libc.so.6 (0x000074f686e00000)
	libm.so.6 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libm.so.6 (0x000074f687020000)
	libz.so.1 => /nix/store/chbc3fmijyvb0nb60llgvdd9x7m71lm3-zlib-1.4/lib/libz.so.1 (0x000074f686de0000)
	/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000074f6873f7000)
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592823
base-commit: 0fdf746c540d4ca751a2515f846dc6f9187191bc
