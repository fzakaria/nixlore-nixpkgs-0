From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] [staging] perlPackages: bulk security updates
Date: Mon, 10 Aug 2026 18:13:39 +0000
Message-ID: <551221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551221
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR bumps perl and a couple of perlPackages that have been updated with security patches, and replaces three in-tree CVE patches with the upstream releases that contain the fix.

perl:
- perl: 5.42.0 -> 5.42.3 — CVE-2026-13221, CVE-2026-57432, and the bundled dual-life modules HTTP::Tiny 0.096 (CVE-2026-7017), Socket 2.041 (CVE-2026-12087), Storable 3.37_01 (CVE-2026-57433)
- perl: patch to fix CVE-2026-15534
- perl-cross: Add vendored patch for 5.42.3

perlPackages:

- perlPackages.DBI: 1.648 -> 1.651 — CVE-2026-14380, CVE-2026-14739, CVE-2026-14740, CVE-2026-15043, CVE-2026-15392, CVE-2026-60081, CVE-2026-60082
- perlPackages.Imager: 1.031 -> 1.034 — CVE-2026-13705, CVE-2026-14454, CVE-2026-19082
- perlPackages.Mojolicious: 9.46 -> 9.48 — CVE-2026-14803, CVE-2026-15747
- perlPackages.HTTPDate: 6.06 -> 6.08 — CVE-2026-14741
- perlPackages.CryptDSA: 1.21 -> 1.24 — CVE-2026-14570
- perlPackages.DataEntropy: 0.008 -> 0.010 — CVE-2026-18536
- perlPackages.MojoJWT: 0.09 -> 1.02 — CVE-2026-9537
- perlPackages.CGISession: 4.48 -> 4.49 — CVE-2026-56016
- perlPackages.StringUtil: 1.34 -> 1.36 — CVE-2026-14895
- perlPackages.HTMLGumbo: 0.18 -> 0.20 — CVE-2025-15646
- perlPackages.CSSMinifierXS: 0.13 -> 0.15 — CVE-2026-13593
- perlPackages.ack: 3.9.0 -> 3.10.0 — CVE-2026-49146

Replaces an in-tree patch with the upstream release:

- perlPackages.JSONXS: 4.03 -> 4.04 — CVE-2025-40928
- perlPackages.FileFindRule: 0.34 -> 0.35 — CVE-2011-10007
- perlPackages.CatalystAuthenticationCredentialHTTP: 1.018 -> 1.019 — CVE-2025-40920

Dependencies:

- perlPackages.DevelDeprecate: init at 0.01 — new runtime dependency of Data-Entropy 0.010

Extra:

- perlPackages.Yancy: skip two tests Mojolicious 9.48 breaks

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/551221
base-commit: e4dfa8f76aa258fc20f2aab5b710ce4316f83b70
