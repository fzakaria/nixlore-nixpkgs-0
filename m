From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pywizlight: 0.6.6 -> 0.6.3
Date: Tue, 20 Oct 2026 00:57:34 +0000
Message-ID: <576178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576178
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pywizlight 0.6.4 made `wizlight.state` a list of `PilotParser` objects (multi-zone bulbs). Home Assistant's `wiz` component, the only user in nixpkgs, still expects a single `PilotParser`, so with the 0.6.6 nixpkgs ships every WiZ entity fails to set up:

```
Error while setting up wiz platform for light: 'list' object has no attribute 'get_brightness'
```

Home Assistant pins `pywizlight==0.6.3` and closed its bump PRs until dual-zone support lands (home-assistant/core#177502, home-assistant/core#186933). This goes back to 0.6.3 and sets `skipBulkUpdate` so the bot doesn't bump it again before the manifest requires >= 0.6.4.

I hit this on a NixOS Home Assistant instance with three WiZ bulbs. `home-assistant.tests.components.wiz` passes with 0.6.6 as well, because pywizlight is mocked in those tests.

This PR was written with Claude Code (claude-fable-5-1, reworked with claude-opus-5-5); I reviewed the change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (Home Assistant 2026.10.1 with the pinned library on `PYTHONPATH`: WiZ entities set up, the error is gone)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. (`home-assistant.tests.components.wiz` on 2026.10.4: 59 passed, x86_64 nixpkgs-review 3/3 built; `python3Packages.pywizlight` at 0.6.3 with its tests)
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576178
base-commit: 6347c7ad72a0c708bce6b0c33603e6840a329a03
