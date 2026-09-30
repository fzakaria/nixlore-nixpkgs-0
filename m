From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] various: manual CPE assignments
Date: Wed, 30 Sep 2026 15:15:18 +0000
Message-ID: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assign CPEs to various packages mostly based on CPEs suggested by Repology.
I am working on an automated script to selectively apply CPE suggestions, but while working on that decided to assemble a few manual CPE assignments (that can't be handled by the automation), to packages I consider to be either somewhat important or security critical.

### I am not happy with the suggested CPE assignment
The assignments in this PR are intended to be uncontroversial. If you think further discussion is warranted on some CPE assignment or are unhappy about it, please indicate that in a comment and I'll simply remove the assignment from this PR.

### I was pinged, how should I review this?
Possible review steps:
- Manually evaluate the assigned CPE with `nix-instantiate --eval -A <attrpath>.meta.identifiers.cpe`
- The evaluation should definitely succeed for a package touched in this PR
- Try looking the CPE up in https://nvd.nist.gov/products/cpe, do the results match your expectations?
- Look up the CPE in https://search-vulns.com and consider whether the CVEs are applicable (note that depending on the package, the current version will most likely be unaffected by any CVE, that's not an issue obviously)
- If there was a vulnerability for the package in the past, does the CVE mention a matching CPE? (note that not all CVEs have affected CPE information)

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568700
base-commit: 709cf3d4e363f66fb532418d1f1fe85543dc04f3
