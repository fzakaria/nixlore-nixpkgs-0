From: "mykiwi" <mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php86: 8.6.0RC4 -> 8.6.0
Date: Thu, 19 Nov 2026 14:25:59 +0000
Message-ID: <590480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590480
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP 8.6.0 GA: https://www.php.net/releases/8_6_0.php
Changes: https://github.com/php/php-src/blob/php-8.6.0/NEWS

php86 now uses the default `php.net/distributions` tarball like the other PHP versions, so the pre-release `phpSrc = fetchurl { ... }` override and the now-unused `fetchurl` argument are removed (`mkPhp` keeps its `phpSrc` option for the next pre-release cycle).

The hash matches the official sha256 in the php.net releases JSON, and the tarball's GPG signature (Matteo Beccati, `016895DE9A475111D537A6E69134FF30BC5A99B5`) verifies against `php-keyring.gpg`.

Compared to RC4, this also brings the bundled uriparser 1.0.3 (CVE-2026-48841, from RC5) and the security fixes released today:

16 security advisories fixed in 8.6.0 (7 critical)
- [GHSA-2fjv-p558-g82m](https://github.com/php/php-src/security/advisories/GHSA-2fjv-p558-g82m) / CVE-2026-129182 (critical)
- [GHSA-658j-r8rw-q6mx](https://github.com/php/php-src/security/advisories/GHSA-658j-r8rw-q6mx) / CVE-2026-115560 (critical)
- [GHSA-8mjj-2r7p-4hg2](https://github.com/php/php-src/security/advisories/GHSA-8mjj-2r7p-4hg2) / CVE-2026-129474 (critical)
- [GHSA-fm2m-fjf5-v3cp](https://github.com/php/php-src/security/advisories/GHSA-fm2m-fjf5-v3cp) / CVE-2026-126714 (critical)
- [GHSA-g3vh-838c-65v7](https://github.com/php/php-src/security/advisories/GHSA-g3vh-838c-65v7) / CVE-2026-129481 (critical)
- [GHSA-gr4f-wgx5-jpfv](https://github.com/php/php-src/security/advisories/GHSA-gr4f-wgx5-jpfv) / CVE-2026-129496 (critical)
- [GHSA-qc49-hpvq-g2w6](https://github.com/php/php-src/security/advisories/GHSA-qc49-hpvq-g2w6) / CVE-2026-129289 (critical)
- [GHSA-68fq-fh7h-f8gr](https://github.com/php/php-src/security/advisories/GHSA-68fq-fh7h-f8gr) / CVE-2026-128090 (high)
- [GHSA-f6gg-rchx-xw8j](https://github.com/php/php-src/security/advisories/GHSA-f6gg-rchx-xw8j) / CVE-2026-128064 (high)
- [GHSA-mmf9-xm3v-hg2x](https://github.com/php/php-src/security/advisories/GHSA-mmf9-xm3v-hg2x) / CVE-2026-127960 (high)
- [GHSA-3mg3-cr28-46gc](https://github.com/php/php-src/security/advisories/GHSA-3mg3-cr28-46gc) / CVE-2026-129292 (medium)
- [GHSA-4646-p932-gw34](https://github.com/php/php-src/security/advisories/GHSA-4646-p932-gw34) / CVE-2026-129506 (medium)
- [GHSA-5j3f-64r7-f564](https://github.com/php/php-src/security/advisories/GHSA-5j3f-64r7-f564) / CVE-2026-129538 (medium)
- [GHSA-mg3p-mxj9-g2mm](https://github.com/php/php-src/security/advisories/GHSA-mg3p-mxj9-g2mm) / CVE-2026-129438 (medium)
- [GHSA-q23r-hr55-xmpg](https://github.com/php/php-src/security/advisories/GHSA-q23r-hr55-xmpg) / CVE-2026-15353 (medium)
- [GHSA-x8r7-mg3g-74hg](https://github.com/php/php-src/security/advisories/GHSA-x8r7-mg3g-74hg) / CVE-2026-129501 (medium)

`staging-26.11` already exists; landing this before `release-26.11` branches off (or backporting it) means 26.11 ships 8.6.0 rather than RC4.

AI disclosure: prepared with Claude Code (Claude Opus 5.5), which tracked the release, verified the tarball (GPG signature + php.net checksum), made the change and ran the local builds/tests listed below. I reviewed the change and the results.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - `php`, `php-fpm`, `php-cgi`, `phpdbg` and `pecl` run and report 8.6.0; all 58 default modules load (incl. opcache, `Dom\XMLDocument`).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - nixpkgs-review-gha run (see comment below): x86_64-linux 87/87, aarch64-linux 86/86 built.
    - Also built locally on x86_64-linux: `php86`, `php86.unwrapped` and all 87 rebuilds.
  - [x] [Package tests] at `passthru.tests`.
    - `php86.tests.package`
  - [x] [NixOS tests] in [nixos/tests].
    - `nixosTests.php.{fpm,fpm-modular,httpd,pcre}` for php86 pass on x86_64-linux, run locally as QEMU VMs (my nix daemon can't run the nspawn container variant).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590480
base-commit: d1f817dd691419464ad28cb7b14e39f28b9cd563
