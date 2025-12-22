From: "ncrmro" <ncrmro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uhk-agent: fix permission denied error on NixOS
Date: Mon, 22 Dec 2025 04:39:03 +0000
Message-ID: <473167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473167
X-GitHub-Login: ncrmro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Files copied from the Nix store to `~/.config/uhk-agent/smart-macro-docs` preserve read-only permissions. When uhk-agent tries to update these files on subsequent launches, it fails with `EACCES: permission denied`.

This adds a pre-launch `--run` command to ensure the smart-macro-docs directory is writable before launching the application.

### The Problem

When uhk-agent copies files from the Nix store (which are read-only) to the user config directory, Node.js `fs.cp()` preserves the permissions. On subsequent launches, uhk-agent fails with:

```
Error: EACCES: permission denied, unlink '/home/user/.config/uhk-agent/smart-macro-docs/...'
```

### The Fix

The wrapper now runs `chmod -R u+w` on the smart-macro-docs directory (if it exists) before launching the application.

### Testing

- Built the package locally with `nix build`
- Verified the wrapper contains the fix
- Tested with existing read-only smart-macro-docs directory - permissions are corrected and uhk-agent launches successfully

## Related Issues

- Fixes: https://github.com/UltimateHackingKeyboard/agent/issues/2679
- Fixes: https://github.com/UltimateHackingKeyboard/agent/issues/2652
- Related: https://github.com/NixOS/nixpkgs/issues/423634

cc @nickcao

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473167
base-commit: 4320bad1651aa33e73f1cd219582dd6c49058816
