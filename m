From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sphinx-prompt: disable runtime deps check for requests version
Date: Tue, 07 Oct 2025 21:29:06 +0000
Message-ID: <449659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449659
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Temporarily disable strict runtime dependency checking for `sphinx-prompt` to fix build failures caused by exact version pinning on the `requests` package.

## Problem

Upstream `sphinx-prompt` 1.10.0 has an exact version pin (`requests==2.32.4`) instead of a version range. This conflicts with nixpkgs' current `requests` version (2.32.5), causing build failures for packages depending on `sphinx-prompt`, including `incus-lts`.

## Solution

Add `dontCheckRuntimeDeps = true;` to skip the strict version check until upstream fixes the version constraint.

## Related Links

- Upstream fix in progress: https://github.com/sbrunner/sphinx-prompt/pull/609
- Related issue: #449603

## Testing

```bash
nix build nixpkgs#python3Packages.sphinx-prompt
nix build nixpkgs#incus-lts
```

Both builds succeed with this change.

## Notes

This workaround can be removed once:
1. Upstream merges the fix to relax the version constraint
2. A new sphinx-prompt release is published
3. nixpkgs updates to the fixed version

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449659
base-commit: 269f1d62ef6c77b4f8a2f470bad5d21100370692
