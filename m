From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] romm: 5.2.0 -> 5.3.1
Date: Wed, 30 Sep 2026 16:10:01 +0000
Message-ID: <568721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568721
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rommapp/romm/releases/tag/5.3.0
https://github.com/rommapp/romm/releases/tag/5.3.1

Supersedes #568673. Includes the rq bump from #554928, which 5.3 needs (rq 2.10's `cron.register` has no `name` argument).

5.3 drops rq-scheduler for `rq cron`, moves scans to their own `scans` queue and lets the workers release delayed jobs. A plain version bump leaves the scheduler crashing and scans never running, so the module changes are in the same commit:

- new `romm-scan-worker` unit
- both workers run with `--with-scheduler` (the watcher's rescans are delayed jobs)
- `romm-scheduler` now runs `rq cron`
- nginx COEP/COOP maps cover js-dos, `gzip_static` for the precompressed frontend
- gunicorn defaults follow upstream (4 workers, 65s keep-alive)

The VM test now also checks that a filesystem change ends up as a job on the scan worker.

The 5.3 `filesystem.structure` breaking change only affects `{platform}/roms` libraries and the removed `roms_folder`/`firmware_folder` keys. The module is new in 26.11, so there's no release note for that.

Known gap: PICO-8 (fake-08) has no CDN fallback, so it doesn't work until the runtime is packaged. js-dos falls back to jsDelivr like EmulatorJS does.

starlette is pinned `~= 1.6` upstream, but that was a lockfile-only bump. It runs fine on 1.3.1.

Changes were prepared with Claude Code and reviewed by me.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568721
base-commit: d29a8de3c3646de4927514ec23f31a000818c5d2
