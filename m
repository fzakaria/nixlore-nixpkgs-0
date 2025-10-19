From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] etcd: move to pkgs/by-name, refactor tests, bump version
Date: Sun, 19 Oct 2025 13:25:23 +0000
Message-ID: <453537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453537
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- etcd: refactor tests for all versions
- etcd: move to pkgs/by-name
- etcd_3_6: fix update script
- etcd_3_5: move to pkgs/by-name
- etcd_3_6: 3.6.4 -> 3.6.5
- etcd_3_5: 3.5.22 -> 3.5.24
- etcd_3_4: 3.4.37 -> 3.4.38

Main goal is to fix etcd tests which is unavailable for etcd 3.6. Which unlocks bumping `etcd` to `k3s_3_6` in a future PR.
The `pkgs/by-name` change is to comply with `etcd_3_5` being already moved to `pkgs/by-name`.

To test the new versions:
- `nix build .#nixosTests.etcd.3_6.{single-node,multi-node}`
- `nix build .#nixosTests.etcd.3_5.{single-node,multi-node}`
Or:
- `nix build .#etcd_3_6.passthru.tests.{single-node,multi-node}`
- `nix build .#etcd_3_5.passthru.tests.{single-node,multi-node}`

Since we have functioning tests, this should be an easy review.

CC @dtomvan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/453537
base-commit: 0b3f6f538fdb0f2f803e093885f5b84aab096ddc
