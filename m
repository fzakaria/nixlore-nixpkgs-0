From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprmod: deselect two tests broken by hyprland-schema 0.8
Date: Fri, 06 Nov 2026 20:47:23 +0000
Message-ID: <584150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584150
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprland-schema 0.8 ships the hyprland 0.57 catalog, where `scrolling:follow_focus` is an int without bounds instead of a bool. two tests in hyprmod's `tests/test_schema.py` still expect bounds on every int and a bool for every `depends_on` parent, so #583890 breaks the hyprmod build:

```
FAILED tests/test_schema.py::TestNumericConstraints::test_int_has_min_max - AssertionError: Int option 'scrolling:follow_focus' missing 'min'
FAILED tests/test_schema.py::TestDependencies::test_depends_on_references_bool_option - AssertionError: Option 'scrolling:follow_min_visible' depends_on 'scrolling...
```

this deselects those two tests. hyprmod's latest commit still has both assertions, so updating hyprmod wouldn't help. BlueManCZ/hyprmod#106 relaxes them but isn't merged yet. this should land before #583890 or together with it.

known cosmetic issue, not fixed here: under the new schema the `follow_focus` row is a 0-9999 spinner for a 0-2 option, and it keeps the old description.

tested on x86_64-linux:

- `nix-build -A hyprmod` on master: 897 passed, 2 deselected
- the same commit on top of #583890: builds, 897 passed, 2 deselected
- `hyprmod --help` runs. the full window was not launched
- a throwaway python script under xvfb built the `follow_focus` row against schema 0.8.1 with values 0, 1, 2 and unset, no crash
- treefmt and `ci/nixpkgs-vet.sh master` pass

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

drafted with Claude Code (claude-opus-5-5).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/584150
base-commit: da528342fd122e8c8c94abeb30002aad651fecff
