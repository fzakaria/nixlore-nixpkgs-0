From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netmaker: Service User with Network Access Can Access config files with WireGuard Private Keys
Date: Sun, 08 Mar 2026 03:55:25 +0000
Message-ID: <497798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497798
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29196](https://nvd.nist.gov/vuln/detail/CVE-2026-29196)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0572)
- affected package maintainers: cc @urandom2, @qjoly

## Description

Netmaker makes networks with WireGuard. Prior to version 1.5.0, a user assigned the platform-user role can retrieve WireGuard private keys of all wireguard configs in a network by calling GET /api/extclients/{network} or GET /api/nodes/{network}. While the Netmaker UI restricts visibility, the API endpoints return full records, including private keys, without filtering based on the requesting user's ownership. This issue has been patched in version 1.5.0.

Affected packages
- `netmaker` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)
- `netmaker-full` (1.1.0@nixos-25.11, 1.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gravitl/netmaker/security/advisories/GHSA-4hgg-c4rr-6h7f
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497798
