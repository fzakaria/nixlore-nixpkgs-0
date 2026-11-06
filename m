From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups: 2.4.19 -> 2.4.20
Date: Fri, 06 Nov 2026 12:12:02 +0000
Message-ID: <583991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583991
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OpenPrinting/cups/releases/tag/v2.4.20

Drops the `fetchpatch` entries for CVE-2026-87875 and CVE-2026-87876, which are included in this release.

This release also fixes the following vulnerabilities, which were not patched in nixpkgs:

- CVE-2026-55480: the scheduler creates a predictable PPD temporary file without `O_EXCL` (https://github.com/OpenPrinting/cups/security/advisories/GHSA-jj94-x3qh-ffp9)
- CVE-2026-61702: root-side banner file disclosure via an unvalidated request language (https://github.com/OpenPrinting/cups/security/advisories/GHSA-gq9p-4w7m-2f5g)
- CVE-2026-55453: IPP backend status-line injection can rewrite the queue PPD (https://github.com/OpenPrinting/cups/security/advisories/GHSA-7hqf-mfhx-7r3v)
- CVE-2026-55467: fax option values bypass the CVE-2026-34980 control-character sanitizer (https://github.com/OpenPrinting/cups/security/advisories/GHSA-69qc-prxg-h2c7)
- CVE-2026-105326: argument injection into sendmail from the mailto notifier (https://github.com/OpenPrinting/cups/security/advisories/GHSA-r4wf-366f-f6g3)
- GHSA-7j85-5r23-xhvh: read-only IPP attribute filter bypass leads to persistent DoS
- GHSA-w9hj-hq9p-m7f6: malformed IPP attribute names bypass the CVE-2026-34980 mitigations
- GHSA-qqm8-4q5h-jg55: NULL pointer dereference in `cupsdCheckJobs` after temporary printer deletion
- GHSA-fw7q-ww8w-phx8: `job-presets-supported` values allow PPD filter injection
- GHSA-wjc4-qhjr-5m5x: unauthenticated DoS via repeated IPP group tags
- GHSA-gj33-wxpv-6fgg: TOCTOU in the scheduler's startup permission checks
- GHSA-pwg4-pv39-8c22: double free in class management

close https://github.com/NixOS/nixpkgs/issues/572388
close https://github.com/NixOS/nixpkgs/issues/574783

https://github.com/NixOS/nixpkgs/issues/572390 (CVE-2026-107885) is not fixed by this release; upstream has the fix on the `2.4.x` branch for the unreleased 2.4.21.

This targets `staging` because `cups` is a dependency of the Darwin stdenv bootstrap (`apple-sdk` builds `cups-headers` from its `src`), as well as of `gtk3` and `qtbase`. A local `ci/eval` comparison against the base reports about 12600 rebuilds on Linux and 63000 on Darwin, with `10.rebuild-darwin-stdenv`.

The package change was written and the vulnerability list was compiled with the help of Claude Code (claude-fable-5-1); I reviewed the diff, the advisories and the rebuild measurement myself. This PR description was also drafted with the same tool.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583991
base-commit: 63c6e2b8bbbe77ba30d804637014106c71a48f53
