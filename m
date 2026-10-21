From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] openbsd: add boot and login utilities
Date: Wed, 21 Oct 2026 21:27:43 +0000
Message-ID: <577026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577026
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package OpenBSD's `init`, `stat`, `getcap`, and `passwd`. Install `netstart` and OpenBSD's protocol and service databases alongside `rc`, including the `icmp6` and `carp` aliases.

These are prerequisites for NixBSD's OpenBSD boot and login support. Setuid permissions for `passwd` are supplied by the system's wrappers.

Validation:

- Before rebasing: cross-built all five packages on `x86_64-linux` for `x86_64-openbsd`; checked the utility binaries' targets and permissions and the installed network databases.
- After rebasing onto `327862dd0a5f`: evaluated all five derivations with import-from-derivation disabled, checked formatting, and confirmed the patch is unchanged. No fresh builds after the rebase.
- Equivalent local recipes passed NixBSD VM boot/login, protocol alias checks, service checks, and an unprivileged Nix daemon build. Those VM tests used NixBSD's existing pin and compatibility overrides.

Prepared with assistance from Codex (gpt-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577026
base-commit: 967322a067dfa9b152c7bc201169134532f5e170
