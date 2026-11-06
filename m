From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/docker: make dockerd apply AppArmor profiles when security.apparmor.enable
Date: Fri, 06 Nov 2026 02:44:00 +0000
Message-ID: <583848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583848
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #22953

On NixOS, containers always ran `unconfined` even with `security.apparmor.enable = true`, and `docker run --security-opt apparmor=<nonexistent>` was silently accepted.

## Root cause

dockerd only sets `process.apparmorProfile` in the OCI spec if containerd's `apparmor.HostSupports()` returns true. That function requires `/sbin/apparmor_parser` to exist. NixOS has no `/sbin`, so it was always false and runc never received a profile (`process.apparmorProfile` was `null` in the container's `config.json`).

## Changes

When `security.apparmor.enable` is set:

- add `apparmor-parser` to the docker service `path` (dockerd execs it to load its generated `docker-default`)
- symlink `/sbin/apparmor_parser` via `systemd.tmpfiles`
- provide `/etc/apparmor.d/tunables/global` (plus `apparmor-profiles` in the include path). moby only includes `<tunables/global>` in the generated profile if that file exists literally; otherwise the profile fails to load with `Failed to find declaration for: @{HOMEDIRS}`.

Adds a NixOS test node asserting a container reports `docker-default (enforce)`.

## Testing

- `nixosTests.docker` passes on x86_64-linux (the new subtest fails without the `tunables/global` part, as found while iterating).
- Also running on a real system (Docker 29.9.2, runc 1.5.2, apparmor 4.1.7): three containers confined as `docker-default (enforce)` with dockerd generating the profile itself, without a hand-written `security.apparmor.policies.docker-default`.

## AI disclosure

The investigation and the patch were done with Claude Code (Claude Sonnet 5.5). I reviewed the diff, ran the NixOS test and verified the behaviour on my own machine.

## Things done

- [x] Fits [CONTRIBUTING.md]
- [x] Follows the [automation/AI policy] (disclosure above)
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583848
base-commit: 7dd597af6a9776394693e4d0fed85dd5ea8d56da
