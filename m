From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.rocmUpdateScript: take maxMajor and tagPrefixes
Date: Tue, 27 Oct 2026 04:25:09 +0000
Message-ID: <579510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579510
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

Prepares `rocmUpdateScript` for `rocmPackages_10` (`update.nix` needed updating).

- New arguments:
  - `maxMajor` (default 7)
  - `tagPrefixes` (default `[ "rocm" ]`, so the current set ignores the `therock-7.x` preview tags)
  - `setName` (default `rocmPackages`)
- Picks the highest matching version, not the first one listed
- Follows GitHub's pagination, and fails on fetch errors instead of reporting no version
- hipfort has a real `rocm-7.14.0` tag, so on master the script now offers 7.14.0 for hipfort
- Rebuilds: none (`passthru.updateScript` only)

### Testing
- Table-driven tests: 5 cases for master, 11 for the `rocmPackages_10` settings (boundaries, ordering, junk, empty)
- Against the live GitHub API: rocm-systems → 7.2.4 (master), 10.1 (`rocmPackages_10`)
- nixpkgs-review: no rebuilds

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579510
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
