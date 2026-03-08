From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netmaker: Insufficient Authorization in Host Token Verification
Date: Sun, 08 Mar 2026 03:55:29 +0000
Message-ID: <497799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497799
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29194](https://nvd.nist.gov/vuln/detail/CVE-2026-29194)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0573)
- affected package maintainers: cc @urandom2, @qjoly

## Description

Netmaker makes networks with WireGuard. Prior to version 1.5.0, the Authorize middleware in Netmaker incorrectly validates host JWT tokens. When a route permits host authentication (hostAllowed=true), a valid host token bypasses all subsequent authorization checks without verifying that the host is authorized to access the specific requested resource. Any entity possessing knowledge of object identifiers (node IDs, host IDs) can craft a request with an arbitrary valid host token to access, modify, or delete resources belonging to other hosts. Affected endpoints include node info retrieval, host deletion, MQTT signal transmission, fallback host updates, and failover operations. This issue has been patched in version 1.5.0.

Affected packages
- `netmaker` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)
- `netmaker-full` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gravitl/netmaker/security/advisories/GHSA-hmqr-wjmj-376c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497799
