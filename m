From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gnome-keyring: 50.0 -> 51.1, enable systemd socket activation
Date: Wed, 11 Nov 2026 13:00:23 +0000
Message-ID: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes: #504370

At login, `pam_gnome_keyring` starts `gnome-keyring-daemon --daemonize --login`. That daemon unlocks the login keyring but joins D-Bus only after a later `gnome-keyring-daemon --start`. Without `--start`, the daemon exits after 120 seconds (`LOGIN_TIMEOUT` in `daemon/gkd-main.c`). GNOME sends `--start` from its XDG autostart entries. Other sessions depend on a Secret Service client that triggers D-Bus activation within those 120 seconds. Otherwise the unlocked daemon exits, and the next client starts a fresh daemon with the login keyring locked.

Upstream ships `gnome-keyring-daemon.socket` and `.service` user units for this. Fedora and Arch build them, and Arch enables the socket by default. nixpkgs builds with `-Dsystemd=disabled` and `# TODO: enable socket activation` since the Meson port (58d1ecc5c362). The series builds the units and enables the socket. `pam_gnome_keyring` then activates the regular daemon through the socket and unlocks the keyring, with no `--login` daemon and no timeout.

The socket needs gnome-keyring 51.1. 50.0 does not export `/org/freedesktop/secrets/collection/login` on D-Bus when the login keyring is created after the daemon starts, which socket activation does on the first login (https://gitlab.gnome.org/GNOME/gnome-keyring/-/merge_requests/99). The series also fixes the swapped `preCheck` and `postCheck` hooks and enables the package tests. It excludes the `import` test, which races its own teardown. That test aborted once on aarch64-linux in https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/43025443058, and the race reproduces on a loaded x86_64-linux host. The other 61 tests passed in ten consecutive x86_64-linux builds. Changelog: https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/51.1/NEWS

Behavior changes, also in the release note:

- A switch on a running system starts the new socket next to the daemon that `pam_gnome_keyring` started. Without guards, systemd takes over the control path, and the old daemon removes the path when it exits. A later switch that changes the service also replaces the unlocked daemon with a locked one. VM runs reproduce both. The socket therefore has `ConditionPathExists=!%t/keyring/control` and `RemoveOnStop=true`, and the service has `restartIfChanged = false` and `BindsTo=gnome-keyring-daemon.socket`. After a switch, the socket starts once the PAM-started daemon has exited: when the user manager next starts, or at a later switch.
- The unit starts the `pkcs11` and `secrets` components, as upstream's `ExecStart` does. D-Bus activation started only `secrets`.

Related: https://github.com/NixOS/nixpkgs/pull/579163 drops the `cap_ipc_lock` wrapper. The service's `ExecStart` uses the same wrapper substitution as the D-Bus and autostart files, so whichever PR merges second needs a rebase.

AI disclosure: the investigation, commits, test and this description were written with the assistance of Claude Code (Anthropic, Claude Opus 5.5) and reviewed by me; each commit carries an `Assisted-by:` trailer.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

`nixpkgs-review` for the other platforms runs through nixpkgs-review-gha once this PR is open; its results will be posted here.

Also ran `nixosTests.gnome`, `nixosTests.gnome-flashback`, `nixosTests.kaidan` and `nixosTests.intune`, which pass.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/586703
base-commit: 03650728e5a43b8b7ddac4cdc521fa3bf191b6a8
