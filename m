From: "rlue" <rlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] romm: Add required systemd services for scan and streaming workers
Date: Sun, 29 Nov 2026 04:11:48 +0000
Message-ID: <594877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594877
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!WARNING]
> All code changes by Claude.

Fixes #589196 and addresses rommapp/romm#5655.

- According to Claude: RomM 5.2 used to use rqscheduler to register jobs on the redis queue; since 5.3, rqscheduler was dropped in favor of `rq cron`.
- The existing package uses rqscheduler, which does not cause any problems but also is a no-op. Without its replacement, a check in [`backend/endpoints/sockets/scan.py`, `_enqueue_scan` → `has_live_worker(scan_queue, …)`](https://github.com/rommapp/romm/blob/5.4.1/backend/endpoints/sockets/scan.py#L1560-L1563) fails (the root cause of #589196).
- This change is also required for #579349 (26.05 → 5.4.1); _i.e.,_ without this PR, the same issue would persist in that backport.
- These changes are based on RomM's [`docker/init_scripts/init` (at tag 5.4.1)](https://github.com/rommapp/romm/blob/5.4.1/docker/init_scripts/init) (specifically, [`start_rq_worker()`](https://github.com/rommapp/romm/blob/5.4.1/docker/init_scripts/init#L293-L313) and [`start_bin_rq_cron()`](https://github.com/rommapp/romm/blob/5.4.1/docker/init_scripts/init#L252-L266)): Docker is the only officially supported deployment path, so the Docker init script is the appropriate reference.
- The aforementioned Docker init script functions are configurable via `$TASK_RESULT_TTL` and `$LOGLEVEL`, and so are the systemd services introduced in this PR (via `services.romm.extraEnvironment`). This PR does not introduce any new nix options under `services.romm`.

## Verification

Manually tested a build, switch, and in-app scan operation:
```
romm-scheduler:   Scheduled 'cleanup_netplay' at '*/30 * * * *'   (+6 more)
romm:             🔎 Scanning
romm-scan-worker: scans: endpoints.sockets.scan.scan_platforms(… scan_type=<ScanType.COMPLETE: 'complete'> …)
romm-scan-worker: ✔️ Scan completed
romm-scan-worker: scans: Job OK (ca834486-5fdc-4849-9ab5-82aaaa10cef6)
romm-scan-worker: job ca834486-… result is kept for 86400 seconds
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [s] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594877
base-commit: 59de3888742687e1d2c2a2cbd3e07dd08ea89130
