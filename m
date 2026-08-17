From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Mon, 17 Aug 2026 21:51:38 +0000
Message-ID: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

1. Reduce the reverse dependency closure so that nix, a critical component, can be released faster
2. Minimizing closures is good
3. Side catch: enable declarative containers on Nixless hosts (e.g. image based deployments)

## Things done

1. Disable Nix by default in all test framework entrypoints
2. Run on Hydra to find new failures, thank you infra!
3. Solve all failures (using e.g. [this](https://hydra.nixos.org/eval/1828190?compare=1828160#tabs-now-fail) as the *input* to my last iteration before (4)) (fixed without another hydra run)
4. Reenable Nix in the legacy endpoints, so that we don't break out-of-tree users. `runTest` still has Nix disabled.
5. Clean up the commit history.
6. Start another hydra eval to test with Nix enabled in the legacy endpoints. Some of the overrides become mere preparations for the switch to `runTest`.
7. Confirm [~0 regressions](https://hydra.nixos.org/eval/1828210?compare=1828160#tabs-now-fail) against tree-equivalent 2cdb5b3f03e35f97238205af97d8ec4cf932f843
    - `vsftpd` passes locally

End state:
- significantly fewer tests depend on Nix, on the order of 1/2 (haven't counted entrypoint calls)
- almost all of the actual nix enabling/disabling work done
- only remaining work is orthogonal and of a different kind: further minimize the Nix reverse dependency closure: https://github.com/NixOS/nixpkgs/issues/386873

-----

- Built on platform:
  - [x] x86_64-linux
    - all of them
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
    - new: `nixosTests.containers-nested-nix` :sparkles:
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553728
base-commit: 223d6e58c8c5c9cef596da13e58f2b568310ee72
