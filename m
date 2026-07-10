From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openfga: security issues < 1.18.0
Date: Fri, 10 Jul 2026 11:13:00 +0000
Message-ID: <540290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540290
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2133)

## [CVE-2026-55689](https://nvd.nist.gov/vuln/detail/CVE-2026-55689)

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**OpenFGA: OIDC audience validation skipped when --authn-oidc-audience is unset**
OpenFGA is an authorization/permission engine built for developers. Prior to 1.18.0, OpenFGA's OIDC authenticator skipped JWT audience validation when authn.method was set to oidc, authn.oidc.issuer was configured, and authn.oidc.audience was not set, allowing a token minted for an unrelated service by the same identity provider to authenticate to OpenFGA. This issue is fixed in 1.18.0.

### References

- [https://github.com/openfga/openfga/security/advisories/GHSA-hcxc-wf8j-23hv](https://github.com/openfga/openfga/security/advisories/GHSA-hcxc-wf8j-23hv) (`x_refsource_CONFIRM`)
- [https://github.com/openfga/openfga/commit/44596773b2e62738720ef215bf7fa04352954271](https://github.com/openfga/openfga/commit/44596773b2e62738720ef215bf7fa04352954271) (`x_refsource_MISC`)
- [https://github.com/openfga/openfga/releases/tag/v1.18.0](https://github.com/openfga/openfga/releases/tag/v1.18.0) (`x_refsource_MISC`)

### Affected packages

- `openfga` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openfga+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.2@nixos-26.05
  - 1.16.1@nixos-unstable
Affected package maintainers: cc @jlesquembre

### Additional comment
```
Needs some backports to stable
```
## [CVE-2026-55170](https://nvd.nist.gov/vuln/detail/CVE-2026-55170)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:P/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**OpenFGA MySQL backend: case-insensitive collation on identifier columns causes incorrect authorization decisions**
OpenFGA is an authorization/permission engine built for developers. Prior to 1.18.0, when MySQL is being used as the datastore and authorization decisions rely on case-sensitive user strings, the tuple, changelog, and authorization_model identifier columns can compare case-distinct values such as user:Alice and user:alice as equivalent, causing two distinct check requests to return the same response. This issue is fixed in 1.18.0.

### References

- [https://github.com/openfga/openfga/security/advisories/GHSA-cf98-j28v-49v6](https://github.com/openfga/openfga/security/advisories/GHSA-cf98-j28v-49v6) (`x_refsource_CONFIRM`)
- [https://github.com/openfga/helm-charts/commit/96d5517a2693ff5def451dee7d6b9d1baeb281f8](https://github.com/openfga/helm-charts/commit/96d5517a2693ff5def451dee7d6b9d1baeb281f8) (`x_refsource_MISC`)
- [https://github.com/openfga/openfga/commit/a2e0dbefc3e01a95c785f81a3563bc6571b08b11](https://github.com/openfga/openfga/commit/a2e0dbefc3e01a95c785f81a3563bc6571b08b11) (`x_refsource_MISC`)
- [https://github.com/openfga/helm-charts/releases/tag/openfga-0.3.9](https://github.com/openfga/helm-charts/releases/tag/openfga-0.3.9) (`x_refsource_MISC`)
- [https://github.com/openfga/openfga/releases/tag/v1.18.0](https://github.com/openfga/openfga/releases/tag/v1.18.0) (`x_refsource_MISC`)

### Affected packages

- `openfga` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openfga+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.2@nixos-26.05
  - 1.16.1@nixos-unstable
Affected package maintainers: cc @jlesquembre

### Additional comment
```
Needs some backports to stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540290
