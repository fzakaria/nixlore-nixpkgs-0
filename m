From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netmaker: Denial of Service via Server Shutdown Endpoint
Date: Sun, 08 Mar 2026 03:55:47 +0000
Message-ID: <497804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497804
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29771](https://nvd.nist.gov/vuln/detail/CVE-2026-29771)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0578)
- affected package maintainers: cc @urandom2, @qjoly

## Description

Netmaker makes networks with WireGuard. Prior to version 1.2.0, the /api/server/shutdown endpoint allows termination of the Netmaker server process via syscall.SIGINT. This allows any user to repeatedly shut down the server, causing cyclic denial of service with approximately 3-second restart intervals. This issue has been patched in version 1.2.0.

Affected packages
- `netmaker` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)
- `netmaker-full` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gravitl/netmaker/security/advisories/GHSA-rhr9-hgcm-x289
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497804
