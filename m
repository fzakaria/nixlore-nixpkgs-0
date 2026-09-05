From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsoup_3: fix several CVEs
Date: Sat, 05 Sep 2026 23:54:54 +0000
Message-ID: <560358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560358
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes 16 CVEs in `libsoup_3`.

I based this list of CVEs on previous work by @LordGrimmauld and @jtojnar (thanks!) and did a separate pass through the list of recent CVEs for libsoup. Applied all patches that made sense to apply. See also earlier discussion in https://github.com/NixOS/nixpkgs/pull/541570.

In the order of the applied patches:

CVE-2026-1539 (https://github.com/NixOS/nixpkgs/issues/488133)
CVE-2026-0719 (https://github.com/NixOS/nixpkgs/issues/487561)
CVE-2026-12478 — follow-up for CVE-2026-0716 (https://github.com/NixOS/nixpkgs/issues/480810)
CVE-2026-6324 — plus regression fix: https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/538
CVE-2026-5119 (https://github.com/NixOS/nixpkgs/issues/505297)
CVE-2026-4271
CVE-2026-2708
CVE-2026-15711 (https://github.com/NixOS/nixpkgs/issues/544163)
CVE-2026-12548
CVE-2026-12549 (https://github.com/NixOS/nixpkgs/issues/534494)
CVE-2026-77014
CVE-2026-77680
CVE-2026-15713 (https://github.com/NixOS/nixpkgs/issues/544161)
CVE-2026-15712
CVE-2026-15714 (https://github.com/NixOS/nixpkgs/issues/544167)
CVE-2026-85534 (https://github.com/NixOS/nixpkgs/issues/560179)

To verify that this does not cause any major breakage (all tested on `x86_64-linux`):

- Verified that all tests apart from HSTS tests still pass when setting `doCheck = true` (HSTS tests are currently expected to fail, see the comment above `doCheck`)
- Verified that the GNOME installer ISO builds (note: I've excluded firefox)
- Verified basic functionality of the GNOME DE and a couple of GNOME applications that depend on `libsoup_3` on a live system based on said GNOME installer ISO
- A second pair of eyes on the upstream changes would nonetheless be appreciated :)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560358
base-commit: 3b8998d6d89a295a298b22c1c82525015b357ca2
