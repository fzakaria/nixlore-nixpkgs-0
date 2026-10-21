From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support: add fetchCpan fetcher
Date: Wed, 21 Oct 2026 22:34:35 +0000
Message-ID: <577075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577075
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `fetchCpan`, a thin wrapper over `fetchurl` for fetching Perl distributions from CPAN, following the same pattern as `fetchPypi`.

It constructs the canonical mirror URL automatically from `pname`, `version`, and `author` (the CPAN author ID), and sets `meta.identifiers.purlParts` for the CPAN PURL type, producing identifiers of the form `pkg:cpan/AUTHOR/Dist-Name@version`.

An optional `extension` parameter (default `"tar.gz"`) handles distributions shipped as `.tgz`. An optional `tarballVersion` parameter handles the rare case where the tarball filename uses a different version string than the `version` attribute (e.g. `v${version}`).

All CPAN packages in Nixpkgs that use a standard `mirror://cpan` URL have been migrated from `fetchurl` to `fetchCpan` (1,895 packages). Six packages with non-standard CPAN paths retain `fetchurl`.

The `nix-generate-from-cpan.pl` script has been updated to emit `fetchCpan` for newly generated packages.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577075
base-commit: 0f584e7c37a52b38bb201f5e7b8d66a74bf62d6a
