From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tuned: restart services when their configuration changes
Date: Mon, 07 Dec 2026 11:40:17 +0000
Message-ID: <598727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598727
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tuned` and `tuned-ppd` read their configuration only at start. Their unit
files come from the package, so `switch-to-configuration` did not restart them
when only the generated files in `/etc/tuned` changed. A new mapping was not
used until reboot, and an invalid `ppdSettings` mapping failed only later.

This adds `restartTriggers`:

- `tuned.service`: `tuned-main.conf`, `recommend.conf` (when generated), and
  each profile from `services.tuned.profiles`.
- `tuned-ppd.service`: `ppd.conf`.

The VM test now switches to a specialisation that changes only
`settings.dynamic_tuning` and `ppdSettings`, and checks that both services
restart.

Fixes #598725

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.tuned`
    - Without the module change: fails, `tuned.service restarted: False`, `tuned-ppd.service restarted: False`
    - With the module change: passes, both restart; existing subtests pass
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Not tested: the `recommend.conf` trigger path (no test sets `recommend`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598727
base-commit: 8a7adbe294f423e528d999d9e4136996fc735701
