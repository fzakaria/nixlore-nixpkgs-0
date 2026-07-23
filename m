From: "pimkoter" <pimkoter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Immich module improvements
Date: Thu, 23 Jul 2026 20:04:35 +0000
Message-ID: <545003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545003
X-GitHub-Login: pimkoter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR resolves permission issues, systemd path setup failures, and socket startup ordering for `services.immich`.

### Key Changes & Justifications

1. **Fix Custom `mediaLocation` Directory Creation:**
   - **Problem:** When `cfg.mediaLocation` pointed to a non-existent parent directory (e.g. `/var/media/immich-storage`), systemd `tmpfiles` failed to create the path because `d` rules do not recursively create missing parent directories with custom permissions.
   - **Fix:** Used `lib.dirOf cfg.mediaLocation` in `systemd.tmpfiles.rules` to explicitly guarantee parent directory existence (`0755 root root`) prior to creating the target media folder (`0750 immich immich`).

2. **Fix Secret Configuration Permissions:**
   - **Problem:** `secretsReplacement.script` generated `/run/immich/config.json` with relaxed file permissions (`0640`/`0650`), triggering security assertion failures in integration testing.
   - **Fix:** Added `chmod 0600 /run/immich/config.json` in `immich-server`'s `preStart` script to enforce strict owner-only access.

3. **Improve Unit Ordering & Socket Dependencies:**
   - Added explicit `requires` and `after` directives targeting `postgresql.service` and `redis-immich.service` in `immich-server` and `immich-machine-learning` to avoid race conditions during system startup.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nix-build -A nixosTests.immich`)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

@jvanbruegge

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545003
base-commit: dae023c3459276c9c615b2f0f6448f2ef8365fe2
