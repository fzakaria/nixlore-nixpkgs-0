From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Mon, 10 Aug 2026 15:36:47 +0000
Message-ID: <551178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are two common ways people use to instantiate pkgs.

1. `import <nixpkgs> { config = ...; }`
1. `nixpkgs.config` in a NixOS module`

Unfortunately they do not behave equivalent. Previous attempts to unify them and fix the various bug reports failed.
Due to subtle regressions.

This PR now adds tests for pinning the behavior of `nixpkgs.config`. So we can work more confidently on the migration.

I've also added tests for the broken behaviors. If we fix those we might need to add release-notes.

Open questions:

- [ ] How should we run the tests? Currently `tests.config-nix-unit` would invalidate on every PR. This is a bit of a chicken-egg problem.

Some broken behaviors pinned:

- `uniq bool` Useless today, would cause eval-error afterwards.
- `mkForce` and other overrides have no effect today. Behavior changes after we fix it; Correct, but should come with release-notes.
- `permittedInsecurePackages` `allowUnfreePredicate` and other freeformOptions have broken merge behavior
- `darwin` runs into infinite recursion with `pkgs` in module arguments
- All definitions get pre-merged. So conflicts never happen, because all later definitions are silently dropped (first one always wins without merge)

In contrast to the previous approach i have moved the tests to be exposed via ci.nix
So @pbsds complaint about it showing-up in all nixpkgs-review's should be addressed.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551178
base-commit: 7742c454b89121e2188e9022458175c821702e41
