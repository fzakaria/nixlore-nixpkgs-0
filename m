From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] etcd: refactor, update script, version bump, pkgs-by-name migration
Date: Sat, 25 Oct 2025 16:14:23 +0000
Message-ID: <455578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455578
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- etcd: refactor tests for all versions
- etcd: move to pkgs/by-name
- etcd_3_6: fix update script
- etcd_3_5: move to pkgs/by-name
- etcd_3_6: 3.6.4 -> 3.6.5
- etcd_3_4: 3.4.37 -> 3.4.38

Main goal is to fix etcd tests which is unavailable for etcd 3.6. Which unlocks bumping `etcd` to `k3s_3_6` in a future PR.
The `pkgs/by-name` change is to comply with `etcd_3_5` being already moved to `pkgs/by-name`.

To test the new versions:
- `nix build .#nixosTests.etcd.3_6.{single-node,multi-node}`
- `nix build .#nixosTests.etcd.3_5.{single-node,multi-node}`
- `nix build .#nixosTests.etcd.3_4.{single-node,multi-node}`
Or:
- `nix build .#etcd_3_6.passthru.tests.{single-node,multi-node}`
- `nix build .#etcd_3_5.passthru.tests.{single-node,multi-node}`
- `nix build .#etcd_3_4.passthru.tests.{single-node,multi-node}`

Since we have functioning tests, this should be an easy review.

CC @dtomvan @jcaesar @numkem @Lillecarl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/455578
base-commit: e9e5f61a0c5c9819a6e9f86f23688e4776184911
