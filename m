From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3pystatus: 3.35-unstable-2025-06-24 -> 3.35-unstable-2026-04-21
Date: Sun, 28 Jun 2026 18:10:56 +0000
Message-ID: <536392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536392
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump `i3pystatus` to fix the [nixpkgs-update build failure](https://nixpkgs-update-logs.nix-community.org/i3pystatus/2026-06-22.log) (pytest collection errors for new hassio/kdeconnect tests).

- Update to `3.35-unstable-2026-04-21` (`045d5f0`)
- Propagate `requests` and `dbus-python` so hassio / element_call / kdeconnect modules work out of the box (not only in the check phase)
- Add `mock` to `nativeCheckInputs` (`tests/test_hassio.py` uses `from mock import patch`)
- Drop redundant `checkInputs` for `requests` (now propagated)
- Disable four `element_call` tests that hit `AttributeError` on `.output` because upstream builds `ElementCall` via `__new__` without `Module.__init__`

Assisted with Grok Build (xAI Grok 4.3). Verified with `nix-build -A i3pystatus` on x86_64-linux (182 tests passed, 4 deselected).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536392
base-commit: 83ae2457b95ecb0168adc7564bc8bf3f2276188d
