From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: bound a single retry attempt separately from the total budget
Date: Thu, 20 Aug 2026 15:06:00 +0000
Message-ID: <554716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554716
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gives test driver methods an `attempt_timeout` as a `retry`-level dial in addition to its existing total `timeout`, which this defaults to. Time-out duration of the final attempt (past total time-out) reduces to `attempt_timeout`, shortening its worst-case, if `attempt_timeout` is set.

## Checks

- `nixos/tests/nixos-test-driver/attempt-timeout.nix` (new)
- `nixosTests.login` (exercises `wait_until_tty_matches`)
- `nixosTests.xterm` (`wait_for_x`, `wait_for_window`)
- `nixosTests.nixos-test-driver.busybox`

### Measured

| | with this change | without it |
|---|---|---|
| `wait_until_succeeds` on a command that blocks, `timeout=20s`, `attempt_timeout=2s` | 23.06 s, retried throughout | **2 attempts** -- the first run and `retry`'s final one |
| `wait_for_open_port(1234, timeout=5s)` with the SYNs dropped by `iptables` | **11.05 s** | **271.3 s** |

`wait_until_succeeds` passed its total budget straight to `execute` as the per-attempt bound, so a command that blocks consumes the whole budget on the first run and the retry loop never gets a second one. The `wait_for_*` probes passed no bound at all, so each probe fell back to `execute`'s 15-minute default while `retry` only decided whether to start another one. `retry` also runs one final attempt after the budget is spent, unbounded by anything related to the remaining time. A `wait_for_open_port(port, timeout=5s)` against an address that drops packets took 271.3 s.

Assisted-by: Claude:claude-opus-5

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/554716
base-commit: 6d1792e9dcd3ae75f0489d5a01284b0c033e206e
