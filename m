From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] avahi: Handle 5 security findings + 1 NixOS mitigation
Date: Wed, 08 Apr 2026 17:31:30 +0000
Message-ID: <508012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508012
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes:

Handle 5 security findings:

 - CVE-2025-68276 / GHSA-mhf3-865v-g5rc
 - CVE-2025-68468 / GHSA-cp79-r4x9-vf52
 - CVE-2025-68471 / GHSA-56rf-42xr-qmmg
 - CVE-2026-24401 / GHSA-h4vp-5m8j-f6w3
 - CVE-2026-34933 / GHSA-w65r-6gxh-vhvc

Add mitigations for:

 - CVE-2024-52615 / GHSA-x6vp-f33h-h32g
     - CVE-2025-59529 / GHSA-73wf-3xmj-x82q  is mitigated by only mitigating CVE-2024-52615

The situation for CVE-2024-52615/CVE-2025-59529 is a bit confusing, but the TLDR is the latter (CVE-2025-59529) is introduced by the “fix” for CVE-2024-52615. There is a pull request for handling CVE-2025-59529, but it is not yet merged upstream, and might be incomplete.

## TBD

 - [x] ~~Does this warrant a release note for a potentially breaking change?~~
 - [ ] Which of the many `CVE-2024-52615` notes should be dropped/kept?
    - ~~`config.warnings`?~~ (To be kept.)
    - commented-out `knownVulnerabilities` entry?
    - commented-out patch?

The `avahi` package can't be outright marked `insecure`, which is what `knownVulnerabilities` would do. There is no way to properly convey "this is a known vulnerability *that we have mitigated*" in the meta attributes.

## Things done

> [!NOTE]
> - Picked `staging` due to the likelihood of 18K+ affected derivations on `x86_64-linux` alone.
> - I'm not sure this qualifies as “critical” considering the time spans involved.
> - Changes were tested against `nixos-unstable` @ 68d8aa3d661f0e6bd5862291b5bb263b2a6595c9.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (Found on `avahi.tests`)
  - [x] [Package tests] at `passthru.tests`. (NixOS tests on `avahi.tests`)
  - [ ] ~~Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.~~
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/508012
base-commit: 73092d5bbf476535e08137ab763c4d080b0a5043
