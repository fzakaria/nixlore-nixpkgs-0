From: "afterthought" <afterthought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild-ng: preserve SSH_AUTH_SOCK in subprocess environment
Date: Sun, 15 Mar 2026 19:00:06 +0000
Message-ID: <500180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500180
X-GitHub-Login: afterthought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The recent environment refactoring in `nixos-rebuild-ng` introduced `_normalize_env` which constructs a minimal environment (only `PATH`) for `subprocess.run` calls. This strips `SSH_AUTH_SOCK` from the environment, breaking SSH agent forwarding when `nix-copy-closure` runs during remote deployments.

## The Problem

When deploying with `nixos-rebuild switch --target-host root@<host>`, the flow is:

1. SSH into the target machine (agent forwarding works via `-A`)
2. Build the system configuration locally
3. Run `nix-copy-closure --to root@<host>` to copy the closure

Step 3 fails because `nix-copy-closure` is executed via `run_wrapper` with an explicit `env={"NIX_SSHOPTS": "..."}`. This triggers `_normalize_env` → `_resolve_env_local` → `subprocess.run(env={"PATH": ..., "NIX_SSHOPTS": ...})`, which **does not include `SSH_AUTH_SOCK`**.

Without `SSH_AUTH_SOCK`, the SSH client inside `nix-copy-closure` cannot locate the forwarded agent socket, resulting in:
```
root@192.168.1.172: Permission denied (publickey,keyboard-interactive).
error: failed to start SSH connection to '192.168.1.172'
```
### Regression

The previous implementation used `os.environ | extra_env` which preserved the full environment. The refactored `_normalize_env` constructs a minimal env from scratch, inadvertently dropping `SSH_AUTH_SOCK`.

## The Fix

Add `SSH_AUTH_SOCK` to the set of environment variables preserved by default in `_normalize_env`, alongside `PATH`. This is consistent with the function's documented purpose of preserving variables that are needed for correct operation.

If `SSH_AUTH_SOCK` is not set in the current environment, it is simply omitted (the `PRESERVE_ENV` sentinel handles this gracefully).

## Testing

- Added `test_normalize_env_preserves_ssh_auth_sock` to verify `SSH_AUTH_SOCK` is preserved by default and that explicit values are not overridden
- Updated existing tests to reflect `SSH_AUTH_SOCK` in remote shell scripts

## Reproduction
```bash
# This fails — nix-copy-closure's SSH has no agent
ssh -A root@host 'env -i PATH="$PATH" NIX_SSHOPTS="-A" nix-copy-closure --to root@host /run/current-system'

# This works — SSH_AUTH_SOCK is preserved
ssh -A root@host 'env -i PATH="$PATH" NIX_SSHOPTS="-A" SSH_AUTH_SOCK="$SSH_AUTH_SOCK" nix-copy-closure --to root@host /run/current-system'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500180
base-commit: 6c00010f27ec6c043610a1e65733265fda3cea55
