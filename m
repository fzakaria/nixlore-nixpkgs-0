From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [TEST] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 18:03:30 +0000
Message-ID: <480436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480436
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR tests #480395 in production

EDIT: later used to test #482470 too.

Outdated notes

### Test 1 (43b219898e70) should "fail":
- Bumps nixpkgs to a 2025-12-18 revision.
- Reverts the earlier bump.
- Reapplies it

This [failed as expected](https://github.com/NixOS/nixpkgs/actions/runs/21043436894/job/60511275081?pr=480436#step:4:56):
```
Error: Error: Multiple commits touch ci/pinned.json in this PR:
d40b6518bace95ce0abe78304c3d9ebebbb9fb3e
cac5910069516f8122a2836fec8221a3e005ada5
43b219898e706d5dbae968621e88078e4c62d1a8
18065c8c13cd173a7911f1b67ec346ffc7f72182
Please ensure only a single commit modifies ci/pinned.json for accurate version matrix evaluation.
```
### Test 2 (cd0b73f24f46b64ed0d25f340f43a8b0f07f3779) should be "ok":
- Bumps nixpkgs to a 2025-12-18 revision.

Attempt 1

This [failed unexpectedly](https://github.com/NixOS/nixpkgs/actions/runs/21044001823/job/60513284413?pr=480436#step:4:56), finding an additional commit that is not part of this PR:
```
Error: Error: Multiple commits touch ci/pinned.json in this PR:
d40b6518bace95ce0abe78304c3d9ebebbb9fb3e
05d622cced19c0f67c73b4afe85014b1e06f3c50
Please ensure only a single commit modifies ci/pinned.json for accurate version matrix evaluation.
```
It lists d40b6518bace95ce0abe78304c3d9ebebbb9fb3e from this PR and  05d622cced19c0f67c73b4afe85014b1e06f3c50 the merge commit. See https://github.com/NixOS/nixpkgs/pull/480395/changes#r2695743434.

Attempt 2 (with the PR updated to use HEAD SHA) seems to work:
https://github.com/NixOS/nixpkgs/actions/runs/21045169842/job/60517468599?pr=480436#step:4:61
```
Found pinned.json commit: cd0b73f24f46b64ed0d25f340f43a8b0f07f3779
```
However the `report` job unexpectedly finds changed outPaths:
https://github.com/NixOS/nixpkgs/actions/runs/21045169842/job/60525175036?pr=480436#step:3:82
```
Error: lixPackageSets.git.lix on aarch64-linux has changed outpaths!
Note: This indicates that commit cd0b73f24f46b64ed0d25f340f43a8b0f07f3779 (which modified ci/pinned.json) also contains other changes that affect package outputs. Please ensure ci/pinned.json is updated in a standalone commit.
```
Despite eval's comparison reporting _zero_ changes.

### Test 3 (827ad3708fbb98cbddcd3eac86ce5be2565f5568) should be "ok":
- Bumps nixpkgs to a 2025-12-18 revision.
- Modifies an unrelated package in a separate commit

Attempt 1: fails unexpectedly:
- `versions` finds the correct commit:
  https://github.com/NixOS/nixpkgs/actions/runs/21045403802/job/60518361251?pr=480436#step:4:61
  ```
  Found pinned.json commit: cd0b73f24f46b64ed0d25f340f43a8b0f07f3779
  ```
- `report` complains that 827ad3708fbb98cbddcd3eac86ce5be2565f5568's parent (cd0b73f24f46b64ed0d25f340f43a8b0f07f3779) has rebuilds:
  https://github.com/NixOS/nixpkgs/actions/runs/21045403802/job/60519795391?pr=480436#step:3:82
  ```
  Error: lixPackageSets.git.lix on aarch64-linux has changed outpaths!
  Note: This indicates that commit cd0b73f24f46b64ed0d25f340f43a8b0f07f3779 (which modified ci/pinned.json) also contains other changes that affect package outputs. Please ensure ci/pinned.json is updated in a standalone commit.
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480436
base-commit: 5d8d87d59c2c7b4e294333dbe73b7ae7a35e9439
