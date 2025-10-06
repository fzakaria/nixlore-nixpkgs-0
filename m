From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] binutils: patch 2.44 with backported 2.45 CVE fixes
Date: Mon, 06 Oct 2025 20:46:54 +0000
Message-ID: <449250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449250
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two outstanding CVEs are present in `binutils` 2.44:

- https://nvd.nist.gov/vuln/detail/CVE-2025-5244
- https://nvd.nist.gov/vuln/detail/CVE-2025-5245

Those links include direct references to the corrective commits, which is what these diffs are derived from.

Although 2.45 includes the fixes, as noted in #431912, the odd-numbered releases exclude `gold`, which would introduce a lot of breakage, and this should go in sooner than we could get a large breaking change in esp. before 25.11. As discussed in `#staging` on Matrix; we _should_ deprecate `gold` eventually but that's out of scope in the immediate-term so that we can just patch these CVEs.

I built this myself to confirm it's buildable but obviously something like `binutils` lives deep down in the dependency tree so it's branched off `staging` and will likely cause large rebuilds.

In addition to the listed maintainers, @fabianhjr was highlighted in Matrix so I'm doing so here as well in case additional eyes should be here.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449250
base-commit: c4de6e0737d4e1eff27e8cfcb2e93470f010905e
