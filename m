From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acl2-minimal: fix aarch64-linux build
Date: Sat, 23 May 2026 05:15:06 +0000
Message-ID: <523245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523245
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[![](https://hydra-banner.harinn.dev/build/329251400)](https://hydra.nixos.org/build/329251400)

ZHF: #516381

This PR fixes the the `acl2-minimal` package on `aarch64-linux` after its build was broken by #440168. Specifically, acl2-devel/acl2-devel@0632b37adffb6b5fd71d8438d519133281f837ec added a test that fails on this platform with the following error message:
```
  This Lisp is unsuitable for ACL2, because it failed
a check that floating-point overflow causes an error.
```
To deal with this, we add an patch for `aarch64-linux` which uses the same approach ACL2 already takes for [Allegro](https://franz.com/support/documentation/excl-ops.html#exceptional-floating-point-number-p) and LispWorks: check for non-finite values and throw an `error` if you see one.

Upstreaming this seems nontrivial, since the [ACL2 contributing docs](https://www.acl2.org/doc/index.html?topic=ACL2____HOW-TO-CONTRIBUTE) say this:

> While the community is invited to submit contributions to the [Community Books](https://www.acl2.org/doc/index.html?topic=ACL2____COMMUNITY-BOOKS), source files outside of the `books/` directory should not be modified, except by system maintainers.
>
> Suggestions for system changes can be emailed to [Matt Kaufmann](mailto:kaufmann@cs.utexas.edu). (Prospective system developers should see the [developers-guide](https://www.acl2.org/doc/index.html?topic=ACL2____DEVELOPERS-GUIDE).)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/523245
base-commit: e58e40ad6fa436cdf59ad01d24562821f2e7baed
