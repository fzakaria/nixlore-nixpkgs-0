From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] stdenv.meta: Fix erroneous CPE generation and documentation
Date: Wed, 08 Apr 2026 20:27:52 +0000
Message-ID: <508061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508061
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, a couple of changes:

 - The `edition` field documentation was misleading; it shouldn't be used at all.
 - The `update` field documentation was plainly wrong, ***please read*** the commit messages for the rationale.
 - The results from either `cpePatchVersionInUpdateWithVendor` or `tryCPEPatchVersionInUpdateWithVendor` are wrong.

The TLDR is that the `update` field should be used for additional "labels" attached to a version by upstream. The version number ***including the patch level***, should be in the `version` field. At least, according to the document that this refers to, and according to the actual usage data provided by the NVD directly.

This change simply removes `cpePatchVersionInUpdateWithVendor` and `tryCPEPatchVersionInUpdateWithVendor` as they were otherwise unused within Nixpkgs, and unused in any upcoming PRs:

 - https://github.com/NixOS/nixpkgs/pulls?q=cpePatchVersionInUpdateWithVendor
 - https://github.com/NixOS/nixpkgs/pulls?q=tryCPEPatchVersionInUpdateWithVendor

External references are a bit more nuanced:

 - [`tryCPEPatchVersionInUpdateWithVendor`](https://github.com/search?q=%2FtryCPEPatchVersionInUpdateWithVendor%2F&type=code) is trivially demonstrated to be found only in Nixpkgs forks [or some slop]
 - [`cpePatchVersionInUpdateWithVendor`](https://github.com/search?q=%2FcpePatchVersionInUpdateWithVendor%2F&type=code) has found its way in one (1) extra location
    - [In `bombon`](https://github.com/nikstur/bombon/blob/67ae967490cc8cf093d72e49d628d71fbecf38dd/nix/packages/transformer.nix#L46) from @nikstur.

I think it's fair to coordinate with the affected @nikstur about the breakage, instead of doing some lengthy deprecation process. (See https://github.com/nikstur/bombon/pull/193)

Given the facts available, I don't believe this warrants a NixOS release note, but if it does, I will be glad to add that to this PR.

cc @YorikSar, author of the documentation and changes.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (`./lib/tests/release.nix`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/508061
base-commit: b1865fc10f020b237a0b381991e5a18897048c95
