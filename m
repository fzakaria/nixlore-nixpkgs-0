From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CI: add new workflow for test driver tests
Date: Wed, 15 Apr 2026 17:34:20 +0000
Message-ID: <510368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510368
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the test suite for the nixos test driver needs to be triggered manually on PRs.
This PR adds a new github CI workflow that runs the test suite automatically whenever a file under `nixos/lib/test-driver/**` changed. This mechanism does not catch all changes to the test driver but it should cover the majority of breaking changes.

I adopted the 1h timeout and action versions from the existing build.yml.

Since KVM is not available in the github runners, the tests will be very slow but hopefully still finish within 1h.

Open questions:
1. Should we cache the test runs in cachix or not?
2. Do we actually need the limiting trigger on `nixos/lib/test-driver/**` or could we run this on every PR? We could also trigger the workflow based on target branch. Changes to the test driver require a mass rebuild of tests and therefore need to go to the `staging-nixos` branch. We could trigger the workflow only on PRs going to `staging-nixos`.
3. Currently, the `passthru.tests` of the test driver package only declare a single test. We could be adding all the other test driver tests there so ofborg runs them. Then we would not need this workflow at all.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510368
base-commit: 9c2b35e8b9c82cf231b1f9401043cac078fd5cff
