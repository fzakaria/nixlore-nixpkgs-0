From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fider: security issues < 0.36.0
Date: Thu, 12 Nov 2026 20:02:56 +0000
Message-ID: <587350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587350
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3458)

## [CVE-2026-65967](https://tracker.security.nixos.org/suggestions/by-id/71023) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-65967))

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Fider: Server-Side Request Forgery (SSRF) via Webhook URL**
Fider is a feedback portal for feature requests and suggestions. Prior to version 0.34.0, a Server-Side Request Forgery (SSRF) vulnerability exists in Fider due to insufficient validation of webhook URLs. The application allows user-controlled URLs to be fetched by the server without restricting access to internal or external network resources. This enables attackers with administrative privileges to make arbitrary HTTP requests from the server, potentially accessing internal services or cloud metadata endpoints. This issue has been patched in version 0.34.0.

### References

- [https://github.com/getfider/fider/security/advisories/GHSA-g445-xwm7-594r](https://github.com/getfider/fider/security/advisories/GHSA-g445-xwm7-594r) (`x_refsource_CONFIRM`)
- [https://github.com/getfider/fider/releases/tag/v0.34.0](https://github.com/getfider/fider/releases/tag/v0.34.0) (`x_refsource_MISC`)

## [CVE-2026-65840](https://tracker.security.nixos.org/suggestions/by-id/71267) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-65840))

**9.6 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Fider: Cross-Tenant Authentication Bypass via Missing tenant_id Filter in getVerificationByKey**
Fider is a feedback portal for feature requests and suggestions. Prior to version 0.36.0, in multi-tenant mode (HOST_MODE=multi), an attacker can use an email verification key issued by Tenant A to authenticate as the same email address on Tenant B. This completely bypasses tenant isolation and allows unauthorized account takeover across tenants. Single-host deployments (HOST_MODE=single, the default) are NOT affected. This issue has been patched in version 0.36.0.

### References

- [https://github.com/getfider/fider/security/advisories/GHSA-vxjw-gv4f-vq58](https://github.com/getfider/fider/security/advisories/GHSA-vxjw-gv4f-vq58) (`x_refsource_CONFIRM`)
- [https://github.com/getfider/fider/releases/tag/v0.36.0](https://github.com/getfider/fider/releases/tag/v0.36.0) (`x_refsource_MISC`)

## Affected packages

- `fider` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fider+in%3Atitle))
  - 0.27.0@master
  - 0.27.0@release-26.05

## Affected package maintainers

@niklaskorz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587350
