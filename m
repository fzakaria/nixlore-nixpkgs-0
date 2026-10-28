From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cloudflare-warp: add logLevel option
Date: Wed, 28 Oct 2026 17:59:50 +0000
Message-ID: <580166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580166
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- warp-svc writes its debug-level output to stdout without syslog priorities and has no way to configure it.
- journald stores every line at priority `info`.
- `LogLevelMax=` cannot separate the levels: every line has priority `info`. `LogLevelMax=warning` (as in #507309) drops warnings and errors along with the noise.
- on one of my always-connected clients this came to about 130k lines (40 MB) per day, mostly DEBUG and INFO. Users have reported the daemon filling disks since 2023, with no response from Cloudflare.
  - https://community.cloudflare.com/t/warp-svc-fill-my-server-disk-with-log/561281
  - https://community.cloudflare.com/t/warp-client-logging-configuration/777324

This PR adds a configurable option `services.cloudflare-warp.logLevel` (`info`, `warn`, `error`; default `null`)

notes:

- Continuation lines and stderr (panics included) have no level prefix and are always kept.
- `NO_COLOR=1` is now always set. warp-svc emits ANSI colors even when stdout is not a TTY.
- The daemon's own logs under `/var/log/cloudflare-warp`, which `warp-diag` collects, are unaffected.

Tested with cloudflare-warp 2026.8.2115.0 in a local NixOS VM test with `logLevel = "warn"`: all DEBUG and INFO lines were dropped; WARN, ERROR, a backtrace, and systemd's messages about the unit were kept. The test is not included because warp-svc is unfree.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580166
base-commit: 47d29a47656cd746e0e151068198430f77ad9830
