From: "barrelful" <barrelful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stirling-pdf: 2.14.2 -> 2.14.3
Date: Fri, 07 Aug 2026 19:09:57 +0000
Message-ID: <550280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550280
X-GitHub-Login: barrelful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates both `stirling-pdf` and `stirling-pdf-desktop` to 2.14.3.

Release notes: https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v2.14.3

The Gradle dependency manifest and npm dependency hash were regenerated. JPDFium is updated to 1.0.4; all bundled Linux x86_64 ELF objects report a non-executable `GNU_STACK` (`RW-`), so the previous executable-stack rewrite and its build-only tools are removed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. Attempted twice; the local test-driver guest shell timed out before the first assertion, although `stirling-pdf.service` started. A forced package-independent test-driver VM test passed but needed 201 seconds to establish its shell.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Both server and desktop derivations build with their full upstream check phases.
  - The built server started as v2.14.3 and returned HTTP 200 with the Stirling page.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

`nixpkgs-vet` passes against current `master`.

Assisted-by: OpenCode, GPT-5.6 Sol

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550280
base-commit: 9328e894fd32704bff89e219ce4f4415e7a60710
