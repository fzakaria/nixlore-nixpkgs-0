From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netmaker: Privilege Escalation from Admin to Super-Admin via User Update
Date: Sun, 08 Mar 2026 03:55:38 +0000
Message-ID: <497801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497801
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29195](https://nvd.nist.gov/vuln/detail/CVE-2026-29195)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0575)
- affected package maintainers: cc @urandom2, @qjoly

## Description

Netmaker makes networks with WireGuard. Prior to version 1.5.0, the user update handler (PUT /api/users/{username}) lacks validation to prevent an admin-role user from assigning the super-admin role during account updates. While the code correctly blocks an admin from assigning the admin role to another user, it does not include an equivalent check for the super-admin role. This issue has been patched in version 1.5.0.

Affected packages
- `netmaker` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)
- `netmaker-full` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gravitl/netmaker/security/advisories/GHSA-ch3w-9456-38v3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497801
