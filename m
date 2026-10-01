From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/zapret: restart hourly with a timer instead of RuntimeMaxSec
Date: Thu, 01 Oct 2026 12:03:52 +0000
Message-ID: <569001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569001
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #568518.

The module restarts nfqws every hour with `RuntimeMaxSec = "1h"`, added in #347805 because nfqws "loves to crash silently or cause network slowdowns". systemd stops a service that reaches `RuntimeMaxSec` with result `timeout`, so every planned restart logs `Failed with result 'timeout'`, triggers `OnFailure=` and counts as a unit failure.

The first commit keeps the hourly restart, but a timer now does it by running `systemctl try-restart zapret.service`, which ends with result `success`. `Restart = "always"` still covers real crashes. The author of the restart [said in the issue](https://github.com/NixOS/nixpkgs/issues/568518#issuecomment-5918041815) that it would be nice to keep it, but the way it is done can be changed.

The second commit adds `services.zapret.restartInterval`: `"1h"` by default, and `null` turns the restart off. It is a separate commit, so it can be dropped if a minimal fix is preferred.

A config that overrides `RuntimeMaxSec`, for example with `lib.mkForce "infinity"` to stop the restarts, keeps that setting, but the timer now restarts the service as well. `restartInterval = null` replaces such an override.

Checked locally on x86_64-linux:
- A VM test with a 10 s interval and an `OnFailure=` unit that writes a marker file. It is not part of this PR, because there is no `nixos/tests/zapret.nix` yet.
  - The stock module, with `RuntimeMaxSec` forced to 10 s, logs `Failed with result 'timeout'` and `Triggering OnFailure= dependencies`, the marker is written, and `NRestarts` is 1.
  - With this branch, the timer restarts zapret twice, with a new InvocationID and PID each time. `NRestarts` stays 0, `RuntimeMaxUSec` is `infinity`, `zapret-restart.service` ends with result `success`, no marker is written, and zapret's journal has no failure lines.
- `restartInterval` evaluates as intended: the default gives a 1h timer and no `RuntimeMaxSec`, `"6h"` gives a 6h timer, and `null` gives neither the timer nor the restart service. `Restart=always` is kept in all three.
- On my own config, the only change to `zapret.service` is the dropped `RuntimeMaxSec=1h`; the timer and the restart service are added.
- `nix-build ci -A fmt.check` passes, 0 files changed.

cc @Nishimara

Disclosure: written, tested and drafted with help from Claude Code (Claude Opus 5.5).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569001
base-commit: 9c692e389c70de91235ec1f58390e4aa1e331224
