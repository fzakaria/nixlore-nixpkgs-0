From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/smartd: run the notify script for systembus-notify alone
Date: Thu, 01 Oct 2026 12:50:32 +0000
Message-ID: <569022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569022
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The smartd module passes `-M exec <notify script>` to smartd only when mail, wall or x11 notifications are enabled. The condition does not include `systembus-notify`. With `notifications.wall.enable = false` and `notifications.systembus-notify.enable = true`, the script contains the `dbus-send` call, but smartd never runs it. A failing disk then sends no alert, and smartd writes the problem only to the journal.

This PR adds `ns.enable` to the condition. It also adds `nixosTests.smartd`, the first NixOS test for this module. The test gives the VM an emulated NVMe disk, because QEMU's NVMe controller answers SMART queries. It enables `notifications.test` so that smartd sends one test alert at startup, and it waits for that alert as a D-Bus signal on the system bus.

Testing:

- `nix build -L --file . nixosTests.smartd` fails without the module change: smartd never runs the notify script, and the wait times out after 60 seconds
- The same command passes with the module change
- With `dbus-send --system` changed to `--session` in the notify script, the test fails again. Thus the test checks that the alert arrives on the system bus, not only that smartd runs the script

I used Claude Code (claude-opus-5-5) to find the cause, write the change and the test, run the test commands above, and draft this text. I reviewed the change and this text before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569022
base-commit: 3ec1b8b9034fb5c806124324b0e4bc5e50a4f13c
