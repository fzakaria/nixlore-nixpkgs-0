From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ActualBudget missing authorization in sync endpoints allows cross-user budget file access in multi-user mode
Date: Fri, 27 Feb 2026 11:42:40 +0000
Message-ID: <494764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494764
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27638](https://nvd.nist.gov/vuln/detail/CVE-2026-27638)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0422)
- affected package maintainers: cc @oddlama, @PatrickDaG

## Description

Actual is a local-first personal finance tool. Prior to version 26.2.1, in multi-user mode (OpenID), the sync API endpoints (`/sync/*`) don't verify that the authenticated user owns or has access to the file being operated on. Any authenticated user can read, modify, and overwrite any other user's budget files by providing their file ID. Version 26.2.1 patches the issue.

Affected packages
- `actual-server` (25.11.0@nixos-25.11, 26.2.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/actualbudget/actual/security/advisories/GHSA-qmjj-p7m9-wjrv
Upstream patch: https://github.com/actualbudget/actual/commit/9966c024cb75f57943193cac8e42f401efed9d08
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494764
