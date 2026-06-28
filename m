From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] regclient: 0.11.3 -> 0.11.5
Date: Sun, 28 Jun 2026 16:10:49 +0000
Message-ID: <536354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536354
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [Release on GitHub](https://github.com/regclient/regclient/releases/tag/v0.11.5)
* [Compare changes on GitHub](https://github.com/regclient/regclient/compare/v0.11.3...v0.11.5)

Fix failing tests:
```
--- FAIL: TestIsLocal (0.00s)
    --- FAIL: TestIsLocal/localhost. (0.00s)
        regnet_test.go:97: expected true, received false
FAIL
FAIL	github.com/regclient/regclient/internal/regnet	0.013s
FAIL
```
https://nixpkgs-update-logs.nix-community.org/regclient/2026-06-24.log

The darwin check phase failure with sandbox seems to be unrelated to the changes in `regclient` (appears to be some kind of network deadlock), v0.11.3 also fails. I believe Hydra builds with sandbox disabled, so it is not visible there. Even the last version recorded/reported as working (v0.5.7, March 2024, ef0ed76841855b401ab67a81d7dd4f6e1f2fd705) does not pass it. It could be caused by changes in Nix/nixpkgs.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536354
base-commit: 452b780d2143aadb0f2ef42496ca7ea2c8b51973
