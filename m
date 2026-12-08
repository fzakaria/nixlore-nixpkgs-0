From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calico app-policy discloses sensitive HTTP request data
Date: Tue, 08 Dec 2026 15:59:50 +0000
Message-ID: <599425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599425
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3899)

## [CVE-2026-41188](https://tracker.security.nixos.org/suggestions/by-id/85769) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-41188))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Calico app-policy discloses sensitive HTTP request data**
Calico's Dikastes application layer policy (ALP) server writes sensitive HTTP request data to its log at Debug level. When Dikastes is started with the --debug flag, every HTTP request evaluated through Envoy's ext_authz filter causes the request headers to be written verbatim to the container's standard output. This includes Authorization, Cookie and custom authentication headers such as X-Api-Key, and the full request path including the query string. If Envoy is configured to forward request bodies to the authorization server, the request body (up to the configured size limit) is logged as well. These logs can be read by any principal with access to pods/log in the namespace, from the node's container log files, and through any downstream log-collection pipeline. An attacker with read access to those log sinks can harvest live application credentials without further interaction with the workload. Dikastes is not deployed by a default Calico installation and does not log at Debug level by default. It is strongly advised to avoid running with --debug flag in production.

### References

- https://github.com/projectcalico/calico/pull/12588 (`patch`)
- https://github.com/projectcalico/calico/pull/12604 (`patch`)
- https://github.com/projectcalico/calico/pull/12606 (`patch`)
- https://www.tigera.io/security-bulletins/tta-2026-007/ (`vendor-advisory`)

### Additional comment
```
26.05 needs a bump
```
## Affected packages

- `calico-app-policy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calico-app-policy+in%3Atitle))
  - 3.32.4@master
  - 3.31.5@release-26.05
  - 3.32.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599425
