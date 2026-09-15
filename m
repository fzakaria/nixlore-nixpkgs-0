From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] octoprint.plugins: fix 5 plugins failing to load on Python 3.13
Date: Tue, 15 Sep 2026 04:05:38 +0000
Message-ID: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Five packaged OctoPrint plugins fail to load under OctoPrint on Python 3.13 due to missing/incorrect propagated dependencies (or a removed stdlib module), so they're silently dropped from the plugin list at startup — no error surfaces anywhere except the OctoPrint service log. Found via a systematic sweep: built an env with every packaged plugin and ran OctoPrint's actual `octoprint.plugin.core.PluginManager.reload_plugins()` against it.

```
ERROR:octoprint.plugin.core:Error loading plugin DisplayLayerProgress
...
ModuleNotFoundError: No module named 'past'

ERROR:octoprint.plugin.core:Error loading plugin PrintTimeGenius
...
ModuleNotFoundError: No module named 'pkg_resources'

ERROR:octoprint.plugin.core:Error loading plugin curalegacy
...
ModuleNotFoundError: No module named 'past'

ERROR:octoprint.plugin.core:Error loading plugin firmwareupdater
...
ModuleNotFoundError: No module named 'past'

ERROR:octoprint.plugin.core:Error loading plugin prusaslicerthumbnails
...
ModuleNotFoundError: No module named 'imghdr'
```

**displaylayerprogress**, **curaenginelegacy**, **firmwareupdater**: each imports the Python 2 compatibility shims `basestring`/`unicode` from `past.builtins` (part of the `future` package), which isn't declared as a dependency upstream and is unsupported on Python >= 3.13 in nixpkgs (`future` is `disabled = pythonAtLeast "3.13"`). In all three, these names are only ever used as their Python 3 equivalents (`basestring` for isinstance checks matching `(bytes, str)`, `unicode` unused or equivalent to `str`), so this patches out the dead Python 2 codepath instead of depending on the unsupported `future` package.

**printtimegenius**: imports `pkg_resources` at module load time but only declares `psutil`/`sarge` as propagated deps. `setuptools` no longer ships `pkg_resources` as of 83.0.0, so this adds `pkg-resources-backport`, nixpkgs' existing compat shim for this (already used by several other packages, e.g. `slack-bolt`, `liccheck`, `webargs`).

**prusaslicerthumbnails**: imports `imghdr`, part of the standard library removed in Python 3.13 (PEP 594). Still present in upstream's latest release (1.2.3), so a version bump alone wouldn't fix it. Adds `standard-imghdr`, nixpkgs' backport of the removed module, already used by several other packages (e.g. `autokey`, `inventree`, `tandoor-recipes`).

Also adds `octoprint.tests.pluginsLoad`, a regression test that builds every packaged plugin and asserts OctoPrint's own `PluginManager` can actually load all of them — i.e. it automates the exact sweep described above. It's the first commit in this PR, before any of the fixes, so it demonstrably fails on its own (all 5 plugins listed above) and passes once the fix commits are applied on top.

Also ran the general `nixosTests.octoprint` VM test (`nix build '.#legacyPackages.x86_64-linux.nixosTests.octoprint'`) — passes. Note it uses the default `services.octoprint.plugins` (empty), so it doesn't exercise these plugins directly; it does confirm the change doesn't break `octoprint`'s eval/build/service startup in general.

Verified all five fixes:
- `nix build` on all 5 `octoprint.tests.plugins.*` attrs succeeds.
- Built a real `octoprint.python.withPackages` env containing **every** packaged OctoPrint plugin (all 30) and ran OctoPrint's actual `PluginManager.reload_plugins()` against it — all previously-failing plugins now load with zero errors, and no other plugin in the set regressed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Results posted below.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563428
base-commit: 8a4c7e29236daee8eee56f8fd677d3cb1a058769
