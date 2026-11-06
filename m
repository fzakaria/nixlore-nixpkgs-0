From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/containers: start nspawn in the supervisor subgroup
Date: Fri, 06 Nov 2026 12:26:45 +0000
Message-ID: <583993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583993
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`container@` now sets `DelegateSubgroup=supervisor`, as systemd's own `systemd-nspawn@.service` does.

Without it, a container started with `--forward-journal` (via `extraFlags`) gets no cgroup controllers. nspawn forks `systemd-journal-remote` before it moves itself into `supervisor/`, so the helper stays in the unit's top cgroup. cgroup v2's no-internal-processes rule then makes nspawn's `cg_enable()` fail, and the error is ignored. Podman inside such a container fails with ``controller `pids` is not available``. I hit this on a Raspberry Pi running podman-in-nspawn containers. With `DelegateSubgroup`, systemd starts nspawn in `supervisor/`, the helper is forked there too, and nspawn already handles that case. ExecStartPre/Post are unaffected, since control processes already run in `.control` under `Delegate=`.

The `containers-unified-hierarchy` test gets a second container with `--forward-journal`, and checks that both leave the unit's top cgroup empty and get `pids` delegated. On master the forwarded container's `payload/` has no `pids` controller and the test fails there; with the change it passes. `containers-imperative`, `containers-ephemeral` and `containers-nested` pass too.

I used Claude Code to find the cause, write the change and draft this text; I reviewed all of it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583993
base-commit: 969a1d6dd33dd4f7ad90aa3a3488417aae52822b
