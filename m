From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 13:48:01 +0000
Message-ID: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following draft PR is probably better than this one. I added a comparison in the description of the PR. https://github.com/NixOS/nixpkgs/pull/485453

---

Draft PR showing implementation of the [Contracts RFC-189](https://github.com/NixOS/rfcs/pull/189) as well as 3 contracts example. From this PR, only the `nixos/modules/contracts/default.nix` would be merged as part of the RFC. The rest would happen later.

It is intended to be reviewed after reading the RFC document and also commit by commit.

- [ ] build manual: `(cd nixos/; nix-build release.nix -A manual.x86_64-linux)` (does not work yet)
- [x] `nix-build -A nixosTests.contracts-fileBackup-restic`
- [x] `nix-build -A nixosTests.contracts-secret-hardcodedSecret`
- [x] `nix-build -A nixosTests.contracts-streamingBackup-restic`
- [x] `nix-build -A nixosTests.restic`
- [x] `nix-build -A nixosTests.stash`

Open questions:

- How to build the manual and fix the missing config.contracts error?
   - Should we use imports?
   - Should there be a fix in the evalModules code or somewhere else?
- How to remove the need for the [dual link](https://github.com/ibizaman/rfcs/blob/contracts/rfcs/0189-contracts.md#dual-link) and only require to give the provider to the consumer and not the other way around?

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/432529
base-commit: e0848e60b7d6f2669e53d0e2934c3a8369d2c195
