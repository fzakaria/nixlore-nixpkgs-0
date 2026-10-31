From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kargo: Privilege escalation via Project RBAC management in the Kargo API
Date: Sat, 31 Oct 2026 10:54:07 +0000
Message-ID: <581342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581342
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3265)

## [CVE-2026-61850](https://tracker.security.nixos.org/suggestions/by-id/64029) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-61850))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:H/VI:H/VA:H/SC:H/SI:H/SA:L
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): Low (L)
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

**Kargo: Privilege escalation via Project RBAC management in the Kargo API**
Kargo manages and automates the promotion of software artifacts. From 0.6.0 until 1.8.14, 1.9.9, and 1.10.8, two authorization flaws in the `project-scoped RBAC API` let an authenticated user with delegated permission to manage a Project's `Roles` or `ServiceAccounts` confer permissions exceeding the user's own. A user authorized to edit `Roles` can create, replace, or add rules granting permissions not held by the user; a user authorized to edit a Role's ServiceAccount can bind an identity, including the user's own, to a more powerful Role. A Kargo Role comprises a `ServiceAccount, Role, and RoleBinding` in the Project namespace. Changes are written using the API server's broadly privileged credentials after only a coarse resource-kind edit check, rather than checking each permission being conferred. This permits escalation to Project-administrator access, disclosure of `Project Secrets` and credentials, and modification or deletion of Project resources. Stolen Git, container-registry, or Helm-registry credentials can extend confidentiality and integrity impacts to those external systems. Escalation remains limited to Projects where the attacker already has RBAC-management delegation and does not itself grant cluster-wide or cross-Project access. Default non-administrator roles do not permit these operations; exploitation requires an `administrator-created custom role` granting the relevant permissions and control of an account assigned that role. This issue is fixed in versions 1.8.14, 1.9.9, and 1.10.8.

### References

- [https://github.com/akuity/kargo/security/advisories/GHSA-wp4p-hr79-q4g8](https://github.com/akuity/kargo/security/advisories/GHSA-wp4p-hr79-q4g8) (`x_refsource_CONFIRM`)
- [https://github.com/akuity/kargo/commit/19639678811b486bddb014dabb25397771f3941e](https://github.com/akuity/kargo/commit/19639678811b486bddb014dabb25397771f3941e) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/commit/50d29c10153965114f903645c83eadbe7bf58d3f](https://github.com/akuity/kargo/commit/50d29c10153965114f903645c83eadbe7bf58d3f) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/commit/5ab7c4216a4151f55ea8ef9ff3b9f884dd322578](https://github.com/akuity/kargo/commit/5ab7c4216a4151f55ea8ef9ff3b9f884dd322578) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/commit/72fadd3600b35e6dce67042eb686720a48b45fa3](https://github.com/akuity/kargo/commit/72fadd3600b35e6dce67042eb686720a48b45fa3) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/releases/tag/v1.10.8](https://github.com/akuity/kargo/releases/tag/v1.10.8) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/releases/tag/v1.11.0-rc.1](https://github.com/akuity/kargo/releases/tag/v1.11.0-rc.1) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/releases/tag/v1.8.14](https://github.com/akuity/kargo/releases/tag/v1.8.14) (`x_refsource_MISC`)
- [https://github.com/akuity/kargo/releases/tag/v1.9.9](https://github.com/akuity/kargo/releases/tag/v1.9.9) (`x_refsource_MISC`)

## Affected packages

- `kargo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kargo+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.4@master
  - 1.9.6@release-26.05

## Affected package maintainers

@bbigras

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581342
