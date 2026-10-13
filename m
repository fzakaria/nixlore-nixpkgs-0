From: "fchaix" <fchaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mypaint: fix startup with PyGObject >= 3.51
Date: Tue, 13 Oct 2026 18:55:51 +0000
Message-ID: <573723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573723
X-GitHub-Login: fchaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyGObject 3.51 turned enums without a registered `GType` into stdlib enums, which
replaced the `value_name` attribute with `name`. mypaint 2.0.1 still uses the
former, so it aborts on its way to the main window:
```py
AttributeError: 'UserDirectory' object has no attribute 'value_name'
```
This is the second failure reported in #447234: the original numpy `tostring()`
crash was fixed by #454711, and this is what comes next. The upstream fix
(`7e4ec24`, plus `1a7c622` for PyGObject < 3.51) is unreleased — the commits only
sit in the still-open backport PR mypaint/mypaint#1252, and the `v2.0.x` branch
has not moved since 2020. They also do not apply to the 2.0.1 tarball, where the
affected lines are formatted differently, hence the `postPatch`.

Four call sites are affected: `lib/glib.py`, `gui/device.py` (twice) and
`gui/inputtestwindow.py`. The remaining `value_nick` uses (`gui/layers.py`,
`gui/device.py`, `gui/windowing.py`) are on enums with a registered `GType` and
keep working.

Resolves #447234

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Testing: `nix-build` then `HOME=$(mktemp -d) ./result/bin/mypaint`, which now
reaches the main window instead of crashing; the store path built is identical to
the one produced by the equivalent `overrideAttrs` I had tested before opening
this PR.

Automation disclosure: this change and description were prepared with pi 0.86.0
(LLM agent, model `deepseek-flash`); I reviewed the diff, built it and ran the
binary myself. The commit carries the matching `Assisted-by` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573723
base-commit: 9b3da2f0e7e0e96d3fe0f17bff26a8cbc9e8fa11
