From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.clize: fix test_custom_param_help on Python 3.14
Date: Mon, 16 Nov 2026 03:53:35 +0000
Message-ID: <588875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588875
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#586402 dropped the Python 3.14 skip of `test_custom_param_help`, so
`python314Packages.clize` has failed on Hydra since
(e.g. https://hydra.nixos.org/build/353192256):

    NameError: name 'a' is not defined

The test builds its function with `sigtools.support.f()` and passes the
annotation's name via `locals=`. With lazily evaluated annotations on
Python 3.14 the `locals` are no longer visible when the annotation is
resolved. Passing it via `globals=` instead works on all supported
versions, so the test keeps running rather than being skipped. clize
itself is unaffected: a regular function with the same annotation works
on both 3.13 and 3.14.

ZHF: #584347

cc @thesn10 (author of #586402)

AI disclosure: the root-cause investigation, the fix and this description
were produced with Claude Code (Claude Opus 5.5) and reviewed by me.
Verified locally on x86_64-linux: `python314Packages.clize` fails on
master with the error above; with this change both `python313Packages.clize`
and `python314Packages.clize` pass all 601 tests. clize has no `passthru.tests`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [Package tests] at `passthru.tests`.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588875
base-commit: 07b383c9d5f02bf2406bc98099c6aec83089621e
