From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sstp: unstable-2023-03-25 -> 1.0.20
Date: Wed, 21 Oct 2026 12:27:19 +0000
Message-ID: <576815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576815
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `sstp` (sstp-client) from the unpinned `unstable-2023-03-25` commit to the tagged release 1.0.20, and adopts the package, which had no maintainer.

- Changelog: https://gitlab.com/sstp-project/sstp-client/-/blob/1.0.20/ChangeLog. The entries dated after the old pin are: 1.0.19 (2023-06-17) fixes setting a custom user/group (`--enable-user=sstp-client` resulted in `root`), replaces `sstp-mppe.h` with `sstp-pppd-compat.h`, and fixes a README typo; 1.0.20 (2024-08-02) adds a parameter to raise the ttyS0 speed, disables the route unit tests, fixes a `sprintf` format and a possible integer overflow found by Coverity, and moves to SPDX headers.
- The derivation now uses `finalAttrs` and `tag = finalAttrs.version` instead of a fixed `rev`.
- The maintainer addition is its own commit.

Tested on x86_64-linux (Nix on Ubuntu/WSL): `nix-build -A sstp` builds, `sstpc --version` prints `sstp-client version 1.0.20`, and a local `--check` rebuild passes. The one dependent, `networkmanager-sstp`, also builds against the new `sstp` and references it in `nm-sstp-service` and `nm-sstp-pppd-plugin.so`. On master that package is marked insecure (`CVE-2026-91838`); I built it with the changes of #575922 applied in my local tree, and this PR does not include them. I did not run nixpkgs-review.

I also ran both the old pin and 1.0.20 against a local SSTP server: a throwaway NixOS test with two VMs, SoftEther 4.44 on port 443 and a client using `pppd` + `sstpc`, with a test CA → intermediate → leaf chain generated inside the test (run under TCG, without KVM). With the full chain served and the root CA given, both connect (TLS, PAP, and an IP address assigned over the link) and answer a ping through `ppp0`. With no CA given, or when the server sends only the leaf certificate (and the client is given the root CA, or only the intermediate CA), both fail the same way (`unable to get local issuer certificate (20)` or `unable to get issuer certificate (2)`). So it does not distinguish old from new on #395206. It used PAP only, so MS-CHAPv2 is not covered, and I did not try another server or Windows/RRAS. The test is not part of this PR.

Disclosure: this description was drafted with LLM assistance (Claude, via Claude Code). The build and run checks above were done locally by me and I'm accountable for the claims in it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576815
base-commit: 3504ce52edccab1cc31d5227a4b21ffdb7a938a7
