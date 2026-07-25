From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] octoprint: 1.11.7 -> 1.11.8
Date: Sat, 25 Jul 2026 10:48:30 +0000
Message-ID: <545567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545567
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates OctoPrint to 1.11.8 and the bundled plugins it requires.

Release notes: https://github.com/OctoPrint/OctoPrint/releases/tag/1.11.8

Changes:
- octoprint: 1.11.7 -> 1.11.8
- Bundled plugins bumped in lockstep, as required by 1.11.8 (`OctoPrint-FileCheck>=2025.7.23`, `OctoPrint-FirmwareCheck>=2025.7.23`, `OctoPrint-PiSupport>=2025.7.23`):
  - OctoPrint-FileCheck: 2024.11.12 -> 2025.7.23
  - OctoPrint-FirmwareCheck: 2021.10.11 -> 2025.7.23
  - OctoPrint-PiSupport: 2023.10.10 -> 2025.7.23
- Pin to `python313`. OctoPrint requires Python `>=3.7, <3.14`, but the default `python3` now points at 3.14, which fails to build (e.g. `class-doc`).
- Drop the `tornado` 6.4.2 override. The multiple-host-headers fix is already in the tornado 6.5.x in nixpkgs, which also satisfies OctoPrint's `tornado>=6.5.1,<6.6` requirement.
- Track upstream dependency changes: add `babel`, `libpass` (replaces `passlib`), `limits`, `packaging`, `pytz`, `wheel`; drop `immutabledict`.
- Disable `tests/http_api`. These require a live OctoPrint server and are excluded by upstream's `pytest.ini` (which the build removes).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545567
base-commit: 12ed470109e1127820bf82ea9598680fc63bc272
