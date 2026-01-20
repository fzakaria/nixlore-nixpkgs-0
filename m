From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/github-script/bot: handle deleted maintainer accounts gracefully
Date: Tue, 20 Jan 2026 13:44:11 +0000
Message-ID: <481949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481949
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

When a maintainer deletes their GitHub account, the bot crashes with a 404 error when trying to fetch their user info via `/user/{id}`. This caused the scheduled bot workflow to fail repeatedly (11 consecutive failures over ~3 hours) until manual intervention.

**Root cause:** User `normalcea` (GitHub ID `190049873`) was the maintainer of `qlementine-icons` and was requested for review on PR #481026. After they deleted their account, every bot run tried to look up their user ID and crashed.

**Fix:** Return `null` from `getUser()` for 404 responses and filter out null users when building the reviewers list.

## Testing performed

- [x] Verified that `/user/190049873` returns 404
- [x] Code review of changes
- [ ] Monitor next bot runs after merge

## Related

- Failing runs: https://github.com/NixOS/nixpkgs/actions/runs/21172390098
- Successful run after manual intervention: https://github.com/NixOS/nixpkgs/actions/runs/21173195526

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481949
base-commit: ec637fd4e0dfe814db1ac6b4095bec7b327efcd9
