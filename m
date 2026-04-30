From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nmtrust: 0.1.0 -> 0.1.1
Date: Thu, 30 Apr 2026 13:57:11 +0000
Message-ID: <515077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515077
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch release fixing two silent bugs and improving the privilege model.

**Bug fixes:**
- Fix gawk D-Bus value parsing so connection names containing spaces
  (e.g. "My Home Network") are not silently truncated to the first word,
  which broke exclusion pattern matching for such names
- Fix `userUnits` module generation to union `WantedBy=` lists when the
  same unit is declared under multiple users; previously the last user's
  declaration silently overwrote the others

**Improvements:**
- `nmtrust state` and `nmtrust status` no longer require root; both are
  read-only (D-Bus queries + `systemctl is-active`) and can now be run
  by any user
- `nmtrust-apply` and `nmtrust-eval` services now set
  `Restart=on-failure` + `RestartSec=5` so transient D-Bus failures at
  boot or during NM restarts are retried automatically
- Deduplicate `mkSystemUnitOverrides`/`mkUserUnitOverrides` into a
  single `mkUnitOverrides` function (identical logic, no behaviour change)

Changelog: https://github.com/brett/nmtrust-nix/compare/v0.1.0...v0.1.1

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] NixOS tests (`nixosTests.nmtrust` passes)
  - [x] Package tests at `passthru.tests` (added in this PR)
- [x] Tested basic functionality of all binary files (`./result/bin/nmtrust`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515077
base-commit: 4145b9f7c1fb8babd5a7514a0cb288c7c784f05c
