From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] {zig, zls}: add 0.16.0 versions; default to v0.16.0
Date: Mon, 13 Apr 2026 20:40:35 +0000
Message-ID: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add zig version 0.16.0 as `zig_0_16`.
Release Notes: https://ziglang.org/download/0.16.0/release-notes.html

Add zls version 0.16.0 as `zls_0_16`.
Release Notes: https://zigtools.org/zls/releases/0.16.0/
Diff: https://github.com/zigtools/zls/compare/0.15.1...0.16.0

Modernize zls by using `zigBuildFlags` instead of linking deps in
`postConfigure`. When using `postConfigure` I couldn't build because nix didn't use the cache and couldn't fetch the deps. I looked at more recent PRs of zig packages and adapted the approach used in #500184.

Set the default version of zig to `zig_0_16` and zls to `zls_0_16`.

Pinned `zig` to `zig_0_15` for packages that require zig version 0.15.

Fixed the builds of `odiff` and `river-ultitile` by updating their `build.zig.zon.nix` files. I re-ran `zon2nix` to generate them. For odiff, I had to manually remove `?ref=` parts from `fetchgit` urls and correct some hashes.

Set `__structuredAttrs = true;` for zig and zls.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509719
base-commit: 867ad5a5f9fbc815b1ac1b98259af213f70afd75
