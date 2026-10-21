From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fabric: 3.2.3 -> 3.2.3-unstable-2026-04-07
Date: Wed, 21 Oct 2026 14:46:14 +0000
Message-ID: <576874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576874
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was marked broken in 2cc89a78d143 (python3Packages.fabric: missing support for invoke >= 3, 2026-08-28), having actually been broken by c1aaa60ea5f4 (python3Packages.invoke: 2.2.1 -> 3.0.3, 2026-08-26).  Resolve that breakage by updating to an unreleased version of fabric that has support for invoke v3.

Alternatives considered:

- Creating a separate invoke_2 package pinned to a supported version.  Per pkgs/README.md#versioning, we try to avoid that because of the additional maintenance burden.
- Patching fabric with the upstream commits that add support for v3.  However, there are several commits in the upstream repository that may be relevant, and it's not trivially obvious which ones would be necessary, so taking all the commits up to this point seems safer.
- Relaxing the Python dependency checks.  I have not tested this, but invoke v3 adds some limited backwards-incompatible changes, and I didn't want to assume which of those might be used by fabric or by some downstream package that accesses invoke via importing fabric.

Fixes #575989.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran ~`nixpkgs-review`~ [`npb`](https://github.com/samestep/npb) on this PR.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576874
base-commit: fb122f52ed3bc13fb7dcfb217a437e19219a125e
