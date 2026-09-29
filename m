From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nordvpn: harden sandboxing and fix cross-user permissions
Date: Tue, 29 Sep 2026 14:42:19 +0000
Message-ID: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: [original hardening proposal #547437] and [meshnet PR #564752].

Tighten `nordvpnd`'s systemd sandboxing and fix startup and socket-mode issues that predate the meshnet work. The changes are adapted from `different-error`'s patch, credited via `Co-authored-by`; they have been unable to update the original proposal directly due to a disputed account suspension.

## Changes

- Explicitly load the `tun` and `wireguard` kernel modules instead of relying on another service to load them.
- Add `ProtectSystem=strict`, `RestrictNamespaces`, `RestrictAddressFamilies`, `NoNewPrivileges`, `ProtectControlGroups`, and an explicit TUN `DeviceAllow`. Convert capability settings to list form while retaining only `CAP_NET_ADMIN`.
- Change `nordvpnd.socket` from `0770` to `0660`: UNIX stream sockets need read/write access, not execute bits. Both modes already deny access to other users.
- Start `norduserd` through `default.target` instead of `graphical-session.target`, so it also starts in non-graphical user sessions.
- Run Go tests recursively with explicit exclusions for network access, privileged operations, and network state absent from the sandbox. Construct the skip regex as one quoted argument: indented shell string fragments previously left an empty alternative that skipped every daemon test.
- Extend `nixosTests.nordvpn` to verify process ownership, exact capability bitmasks, polkit rules, loaded kernel modules, TUN device access through the service cgroup, and directory ownership/modes across all four user/group combinations. Add a headless scenario using a lingering user manager without a graphical session.

The documentation retains the reverse-path filtering configuration: systemd sandboxing does not replace that firewall setting. This PR remains independent of the meshnet PR.

## How to test

Enable `services.nordvpn.enable = true;`, add the testing user to the `nordvpn` group, and set `networking.firewall.checkReversePath = "loose";` when using the firewall. Build against this PR with:
```sh
nixos-rebuild build-vm \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/pull/568291/head.tar.gz \
  -I nixos-config=./configuration.nix
```
Check `nordvpn status` and inspect `systemctl show nordvpnd.service`. A real NordVPN account is required to exercise a VPN connection.

## AI disclosure

Originally prepared with Claude Code (Claude Sonnet 5 / `claude-sonnet-5`), then reviewed and revised with OpenCode using GPT-6.1 Sol (`openai/gpt-6.1-sol`). AI assistance covered code and test changes, review, commit messages, and this description. Build and VM checks and live-test commands were executed through OpenCode; I performed the privileged activation and restoration of test configurations on my hardware. Relevant commits carry `Assisted-by:` trailers, and `different-error`'s work retains `Co-authored-by:` attribution.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Testing performed locally

- Built `nordvpn.cli` on `x86_64-linux`; the Go test suite passes. Confirmed the daemon tests now execute after fixing the skip regex, including `daemon` and `daemon/dns`. The only test in `daemon/routes/ifgroup` remains excluded because it requires privileged network changes.
- Ran `nixosTests.nordvpn`: all six scenarios pass, covering the disabled module, four user/group combinations, and headless startup. In the headless scenario, `norduserd` is active while the user's `graphical-session.target` is inactive, and `nordvpn status` succeeds as that user.
- Ran the repository formatter with `--fail-on-change` on the changed files: zero changes. `git diff --check` passes.
- Live-tested on an `x86_64-linux` NixOS 26.05 host with only the NordVPN module/package replaced. Confirmed the sandbox settings, socket mode `0660`, runtime/state directory mode `0750`, and active daemons without restarts.
- Inspected `/proc/<pid>/status`: effective, permitted, bounding, inheritable, and ambient capability sets are exactly `CAP_NET_ADMIN` (`0x1000`), with `NoNewPrivs=1` and seccomp enabled.
- Established a NordLynx VPN connection and retrieved an HTTPS page with HTTP 200. Disconnected afterward, restored the original system generation, and verified normal HTTPS access, active original daemons, and a byte-identical `/etc/hosts`.

The [previous nixpkgs-review report] built the earlier HEAD on `x86_64-linux` and `aarch64-linux`. This revision was tested locally on `x86_64-linux`; I have not run `nixpkgs-review` myself.

[original hardening proposal #547437]: https://github.com/NixOS/nixpkgs/pull/547437
[meshnet PR #564752]: https://github.com/NixOS/nixpkgs/pull/564752
[previous nixpkgs-review report]: https://github.com/NixOS/nixpkgs/pull/568291#issuecomment-6121424045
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568291
base-commit: 2997d8b59c38cc8cacadda24df053aa0b0120abe
