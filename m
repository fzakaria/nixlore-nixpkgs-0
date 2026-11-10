From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.plugincode: fix with pluggy 1.7
Date: Tue, 10 Nov 2026 21:09:02 +0000
Message-ID: <586403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586403
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347

Hydra build: https://hydra.nixos.org/build/352478565
Cause: pluggy 1.7.0 only accepts functions as hookspecs, but plugincode decorates classes with `HookspecMarker`; every plugin manager fails at import with `ValueError: did not find any ... hooks` (aboutcode-org/plugincode#14, aboutcode-org/scancode-toolkit#5363).
Fix: Drop the two `add_hookspecs` calls in `postPatch`. The resulting hooks are never called (plugincode only uses pluggy to load setuptools entry points), so behavior is unchanged. `scancode-toolkit` now passes the plugincode tests; its remaining test failures in `extractcode` are unrelated.
Tested: `nix-build -A python313Packages.plugincode` on x86_64-linux (successful); `nixpkgs-review` is run by the GitHub Actions workflow in this PR

AI disclosure: the fix and this description were drafted with Claude Code (claude-sonnet-5-5). I reviewed the diff and the test results myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586403
base-commit: 35c5b2e094c719c969126f2bdd0f67bda45efda7
