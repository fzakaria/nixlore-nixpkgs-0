From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {tor,mullvad}-browser: 15.0.26 -> 16.0
Date: Thu, 29 Oct 2026 13:15:47 +0000
Message-ID: <580503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580503
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.torproject.org/new-release-tor-browser-160/ (if it's not here yet, it will be once https://gitlab.torproject.org/tpo/web/blog/-/merge_requests/642 is merged)
tb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/tbb-16.0-build1/projects/browser/Bundle-Data/Docs-TBB/ChangeLog.txt
mb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-16.0-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.6.0/releasenotes/
firefox security advisories: https://www.mozilla.org/en-US/security/advisories/mfsa2026-120/

it's that time! this release notably brings us up to firefox 153 esr, as well as adding support for aarch64-linux.

Closes #491286. we've been able to build for aarch64-linux, and even launch the browsers in binfmt_misc with qemu-user, but not do any sort of meaningful wide-scale testing since we don't have a graphical aarch64-linux machine. cc @mio-19 @DaVinci42 @affhp, as folks who have expressed interest in aarch64-linux support before and may be able to test.

backporting note: we *will* have to backport this change. the tor project will no longer be supporting the tb/mb 15.0 release series, nor does upstream mozilla support 140 esr (it's been eol since 2026-09-29, though the tor project backported security fixes on their own last release). programs which need security updates like browsers have always been an exception to the major changes restrictions.

i haven't gotten in any deep testing of tor browser yet, only mullvad browser (though i have been testing TB alphas periodically). will try to get back to TB in a few hours, but anyone else feel free to do so in the interim. its rather unfortunate that the major version updates are tied up with security updates :upside_down_face: 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580503
base-commit: afc75c90ad3041c8c7d9379c7f99589d63f42a94
