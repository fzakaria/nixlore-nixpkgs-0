From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/supplicant: start LAN instances for wired interfaces
Date: Sun, 06 Sep 2026 19:53:03 +0000
Message-ID: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `LAN` udev rule matches `DEVTYPE=="lan"`, which udev never sets, so no `supplicant-lan@` instance starts for wired interfaces. The rule now matches physical Ethernet devices by type `1`, an absent `DEVTYPE` and a `device` link.

The `WLAN` and `LAN` templates were also wanted by `multi-user.target`, which creates a `supplicant-lan@multi-user` instance that waits five minutes for a nonexistent device. Removing that `wantedBy` setting leaves udev to start the instances for real interfaces.

Fixes #559964.

Added a VM test with `networking.supplicant.LAN` on the wired driver. Against the current module, boot is delayed by the bogus instance and `supplicant-lan@eth1.service` never starts; with the fix the eth1 instance is active and the `multi-user.target.wants` link is gone. Passes on x86_64-linux with sandboxing.

Assisted by Claude Code (Claude Fable 5.1) for the issue, fix and tests, and Codex for wording.

Follow-up validation: the expanded `nixosTests.supplicant` passes on x86_64-linux (three VMs; 45.67s test script). It checks wired virtio NICs using systemd's predictable names (`enp0s2` and `enp0s8`), their `SYSTEMD_WANTS` properties, recovery after stopping and re-triggering instances, and explicit-interface precedence over the LAN catch-all. Recovery assertions now wait for the asynchronous udev event to start the service.

Maintenance and additional test coverage assisted by Codex (GPT-6).

Live-handoff follow-up, October 20: named interface assignments now conflict with and start after their matching configured WLAN/LAN catch-all instances. This stops the old daemon before the replacement can use the same control socket, while preserving template/DBUS behavior and grouped-interface escaping.

The extended existing three-VM test passes on the PR's systemd 261.2 runtime (60.58s test script). It exercises catch-all-to-explicit and reverse handoff with a live shared control socket, control-interface PONG readiness, unchanged-rule replay without restarting a needed instance, enabling LAN after the NIC is active, and the existing predictable-name/cold-boot checks. With the identical strengthened fixture and the original module, the explicit switch fails with a real control-socket-in-use error. Formatting and independent adversarial review passed.

This virtual-machine evidence does not replace the still-requested diagnostics from the original physical-hardware reporter.

The handoff revision, tests, independent automated verification and this description were assisted by Codex (GPT-6).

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

https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560660
base-commit: 0bb96917c7a6f4df4a572dab6e584c67394a7f65
