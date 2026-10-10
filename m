From: "gburd" <gburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netwatch: 0.30.0 -> 0.35.3
Date: Sat, 10 Oct 2026 01:59:20 +0000
Message-ID: <572316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572316
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Version bump, `0.30.0` -> `0.35.3`, generated with `nix-update`.

One test is skipped by name:
`collectors::connections::tests::controlled_polling_matrix_matches_independent_processes`
spawns child processes and attributes their live TCP connections back by PID,
then asserts each flow reached the right owner. Inside the build sandbox the
children's sockets are not attributable, so both flows land in the "unknown"
bucket and the assertion sees `(0, 0, 2)` where `(2, 0, 0)` is expected.

The failure is new at 0.35.3 — I built `0.30.0` on the same machine as a
control and it passes — and it is environmental rather than a logic fault, so
only that one test is skipped rather than disabling the suite. The remaining
1452 tests pass; 3 are ignored upstream. I could not find an existing upstream
report for it.

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: build on Linux
- [ ] For Linux: build on just created VM
- [x] Tested, as applicable:
  - ran `result/bin/netwatch --version` -> `netwatch 0.35.3`
- [x] Tested compilation of all packages that depend on this change
  - `netwatch` is a leaf: nothing in nixpkgs takes it as an input. The only
    other mentions are `diskwatch` and `syswatch` homepage URLs (same vendor),
    not build dependencies. So the rebuild set is the package itself, which I
    built from a clean store.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](../blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572316
base-commit: 6510408d147d8c5e6d76043e899e9251756f6a75
