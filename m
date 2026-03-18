From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pre-commit: fix meta hooks on non-NixOS Nix installs
Date: Wed, 18 Mar 2026 21:04:40 +0000
Message-ID: <501148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501148
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

When running `pre-commit run --all-files` with `repo: meta` hooks
(`check-hooks-apply`, `check-useless-excludes`) on a non-NixOS Nix install
(e.g. home-manager), the following error occurs:

```
/nix/store/.../python3.13: Error while finding module specification for
'pre_commit.meta_hooks.check_hooks_apply'
(ModuleNotFoundError: No module named 'pre_commit')
```

## Root Cause

`_entry()` in `pre_commit/clientlib.py` builds the shell command for meta hooks
using the bare `sys.executable` path. On Nix, the pre-commit binary is a wrapper
that injects dependencies via `site.addsitedir()`. Subprocesses spawned directly
via `sys.executable` bypass these injections, so `import pre_commit` fails.

## Fix

Apply the same fix already used for the `pygrep` language in
`pygrep-pythonpath.patch`: pass `PYTHONPATH` from `sys.path` to the subprocess.

Because the meta hook entry is a plain string processed via `shlex.split()`, the
`PYTHONPATH` is prepended using `env PYTHONPATH=...` rather than passed as a
keyword argument to `xargs`.

## Testing

The patch was verified locally by overriding `pre-commit` via `overrideAttrs` in
a home-manager config. All nixpkgs tests pass with the patch applied (715 passed,
1 skipped, 3 xfailed — identical to unpatched).

## Checklist

- [x] Tested the change by building locally and running the test suite
- [x] Minimal change — mirrors the existing `pygrep-pythonpath.patch` precedent

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501148
base-commit: c2b0a5fcddd45ee1b0730fb8052e63438547c381
