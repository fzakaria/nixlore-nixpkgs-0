From: "hydroakri" <hydroakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] display-managers: use absolute PAM module paths
Date: Sat, 16 May 2026 02:21:29 +0000
Message-ID: <520695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520695
X-GitHub-Login: hydroakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fix build failure when AppArmor is enabled alongside display managers
that use relative PAM module paths.

The AppArmor PAM abstraction in `pam.nix` validates that all `modulePath`
values in `security.pam.services` are absolute paths. Both
`plasma-login-manager` and `ly` used bare filenames (e.g. `"pam_nologin.so"`)
for their PAM rules, causing:

```
error: non-absolute PAM modulePath "pam_nologin.so" is unsupported by apparmor
```

This changes all non-include PAM module paths to absolute store paths
using `${config.security.pam.package}/lib/security/pam_*.so` in both
modules.

Paths using `include`/`substack` control (`"login"`, `"plasmalogin"`,
`"ly"`) are left unchanged — they are filtered out by the assertion
in `pam.nix`.

## Changes

### `plasma-login-manager.nix` (7 rules)

| Service | Rule | Module |
|---|---|---|
| `plasmalogin-autologin` | `auth.nologin` | `pam_nologin.so` |
| `plasmalogin-autologin` | `auth.permit` | `pam_permit.so` |
| `plasmalogin-greeter` | `auth.env` | `pam_env.so` |
| `plasmalogin-greeter` | `auth.permit` | `pam_permit.so` |
| `plasmalogin-greeter` | `account.permit` | `pam_permit.so` |
| `plasmalogin-greeter` | `password.deny` | `pam_deny.so` |
| `plasmalogin-greeter` | `session.unix` | `pam_unix.so` |

### `ly.nix` (3 rules)

| Service | Rule | Module |
|---|---|---|
| `ly-autologin` | `auth.nologin` | `pam_nologin.so` |
| `ly-autologin` | `auth.ly-normal-user` | `pam_succeed_if.so` |
| `ly-autologin` | `auth.permit` | `pam_permit.so` |

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Built a full NixOS closure with AppArmor + plasma-login-manager
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520695
base-commit: f3cea5c883a83c8731e10c6ef1c1fb301ad2a5b6
