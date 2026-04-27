From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kyverno: Cross-Namespace Read Bypasses RBAC Isolation (CVE-2026-22039 Incomplete Fix)
Date: Mon, 27 Apr 2026 08:37:13 +0000
Message-ID: <513923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513923
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41068](https://nvd.nist.gov/vuln/detail/CVE-2026-41068)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1269)
- affected package maintainers: cc @Scrumplex, @LorenzBischof

## Description

Kyverno is a policy engine designed for cloud native platform engineering teams. The patch for CVE-2026-22039 fixed cross-namespace privilege escalation in Kyverno's `apiCall` context by validating the `URLPath` field. However, the ConfigMap context loader has the identical vulnerability — the `configMap.namespace` field accepts any namespace with zero validation, allowing a namespace admin to read ConfigMaps from any namespace using Kyverno's privileged service account. This is a complete RBAC bypass in multi-tenant Kubernetes clusters. An updated fix is available in version 1.17.2.

## References

- [https://github.com/kyverno/kyverno/security/advisories/GHSA-cvq5-hhx3-f99p](https://github.com/kyverno/kyverno/security/advisories/GHSA-cvq5-hhx3-f99p) (`x_refsource_CONFIRM`)
- [https://github.com/kyverno/kyverno/commit/bbf3e5c01391d612968440659028ae98e565a777](https://github.com/kyverno/kyverno/commit/bbf3e5c01391d612968440659028ae98e565a777) (`x_refsource_MISC`)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `kyverno` (1.17.1@nixos-25.11, 1.17.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513923
