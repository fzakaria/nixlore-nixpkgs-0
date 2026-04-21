From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 08:19:00 +0000
Message-ID: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generalises the existing `--sudo` handling into a small `Elevator` abstraction and adds a `run0` backend, so activation commands on the local machine or a `--target-host` can be elevated via systemd's polkit-based `run0` instead of `sudo`.
More backends could be added in the future without major rework.

`--elevate {none,sudo,run0}` selects the backend and `--ask-elevate-password` (`-S`) prompts locally and feeds the password to it. `--sudo` and `--ask-sudo-password` are kept as silent aliases, `--use-remote-sudo` stays deprecated.

For the local case, we run `run0 -- <cmd>` and the user's normal polkit agent (graphical or `pkttyagent`) handles any prompt.

For the remote case there is no controlling terminal over the SSH pipe, so the non-interactive `systemd-run --uid=0 --pipe --wait ...` form is used.
A transient unit does not inherit the SSH login environment, on NixOS its `PATH` is just the systemd store path, so the env-resolution shell wrapper runs in the login shell *around* `systemd-run` and forwards the resolved values into the unit via `--setenv`.
To express that, `Elevator.wrap_remote()` takes the env mapping and command and returns the full remote argv (sudo keeps the env wrapper inside itself, run0 puts it around).

Without `--ask-elevate-password` this relies on a polkit rule on the target granting the deploying user `org.freedesktop.systemd1.manage-units` (e.g. via `security.polkit.extraConfig`).

With `--ask-elevate-password` the remote command is wrapped in `polkit-stdin-agent` (new package), which registers a per-process polkit agent for the `systemd-run` child and answers the PAM conversation from stdin (there is no direct `sudo --stdin` equivalent for polkit).
On the target the agent is looked up as `${toplevel}/sw/bin/polkit-stdin-agent` (falling back to the SSH login `PATH`), so it matches the target's architecture and nixpkgs revision rather than the deployer's.
The new `system.tools.nixos-rebuild.enableRun0Elevation` option puts it there via `environment.systemPackages` and enables polkit by default. Since the toplevel is copied to the target before activation runs, this also works on the very first deploy.

I added a subtest to `nixosTests.nixos-rebuild-target-host` that tests the full `--elevate=run0 --ask-elevate-password` path end-to-end.

Closes #507054.
CC: @Jappie3

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512018
base-commit: 01e2f232e9e2d0b7b0c4031f58b4ff9f05a6f522
