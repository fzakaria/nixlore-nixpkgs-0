From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] sabnzbd: 5.0.4 -> 5.1.2, python3Packages.rarfile: 4.2 -> 4.5, security fixes
Date: Sun, 06 Sep 2026 02:11:12 +0000
Message-ID: <560393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560393
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #542486, #554059 and #557504 to `release-26.05`.

sabnzbd 5.0.4 is affected by four advisories fixed in 5.1.x. Overview: https://sabnzbd.org/wiki/extra/5.1-vulnerabilities.html and https://github.com/sabnzbd/sabnzbd/releases/tag/5.1.2

- https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-xrfq-jhgh-wqch (Critical 9.4): authentication bypass via the logout endpoint. Fixed in 5.1.1.
- https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-rgqj-28c2-gxwp (Critical 9.8): unauthenticated config takeover, RCE. The advisory confirms 5.1.1; `check_apikey()` in `interface.py` is byte-identical in 5.0.4, so stable is likely affected.
- https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-75g3-96fr-7p2r (High 7.5): PAR2 path traversal, RCE. Affected >= 3.1.0. I would rank this higher than the rating implies. From the wiki: "**Unlike the other two, this does not involve the web interface** — it is reachable through normal downloading of untrusted content."
- https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-hxwh-mmrg-p8f5 (Low): arbitrary file deletion via the orphan-job API.

Changelog: https://github.com/sabnzbd/sabnzbd/compare/5.0.4...5.1.2 and https://github.com/sabnzbd/sabnzbd/releases/tag/5.1.2

`python3Packages.rarfile` 4.2 -> 4.5 is required: 5.1.2 calls `rarfile.rar5_s2k` at import and fails to start with 4.2. rarfile 4.3 to 4.5 also fix two High advisories, https://github.com/markokr/rarfile/security/advisories/GHSA-v5rw-pq35-5xw4 and https://github.com/markokr/rarfile/security/advisories/GHSA-94vx-95fq-wwvp. 13 direct consumers on stable, all small Python packages.

`unblob`'s test failure is pre-existing on unmodified `release-26.05`.

Related: unrar backport #560373.

Tested sabnzbd using the module end to end, including the unrar backport.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests): `nixosTests.sabnzbd` passes on this branch, also on plain `release-26.05` and `master`; fails without the rarfile commit as described above.
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests` (same test). Built rarfile consumers on this branch: comicapi, subliminal, ratarmountcore, ratarmount, beets, calibre-web, shelfmark, crosspatch, packj; flexget and komikku not built.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

Automation/AI disclosure: the commits are unmodified cherry-picks from master. The backport reason in the rarfile commit message, this descriptions draft and the test runs were produced with Claude Code (Claude Fable 5.1) and reviewed by me. I added the RCE severity caveat in particular.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560393
base-commit: 8b6d0ac8759bbc2499386ef5bcd7f11ee7f7ff52
