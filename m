From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calico CNI pod annotations allow releasing and taking over other workloads' IP addresses
Date: Tue, 08 Dec 2026 15:53:21 +0000
Message-ID: <599401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599401
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3881)

## [CVE-2026-16789](https://tracker.security.nixos.org/suggestions/by-id/85488) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-16789))

**7.0 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:L/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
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

**Calico CNI pod annotations allow releasing and taking over other workloads' IP addresses**
In Calico deployments that use the Kubernetes API datastore and Calico IPAM, the Calico CNI plugin released a pod's previously recorded IP addresses before assigning addresses requested through the cni.projectcalico.org/ipAddrs annotation. Before a pod has been assigned an IP, those previously recorded addresses are derived from pod annotations, such as cni.projectcalico.org/podIP, which are controlled by whoever creates the pod. The release was performed by address alone, without checking that the address belonged to the pod. A user with privileges to create pods in any namespace could therefore cause Calico IPAM to release IP addresses belonging to workloads in other namespaces and on other nodes. A released address could then be assigned to another pod, including the attacker's own pod in the same request, resulting in duplicate IP addresses, loss of connectivity for the affected workload, and interception or impersonation of traffic destined for it.

### References

- https://www.tigera.io/security-bulletins/tta-2026-008/ (`vendor-advisory`)
- https://github.com/projectcalico/calico/commit/249845fba2e1247fd31374c5ef6e1c9015b238f9 (`patch`)
- https://github.com/projectcalico/calico/commit/5da0756813b3611af29bc31c0f510ca86d6e7ed4 (`patch`)
- https://github.com/projectcalico/calico/commit/a7ce80e637b05624cdd0c7e0fc38ca865dd8e76d (`patch`)
- https://github.com/projectcalico/calico/commit/e4eb6ee63242ff525c14139fdf776dc75758a988 (`patch`)

## Affected packages

- `calico-cni-plugin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calico-cni-plugin+in%3Atitle))
  - 3.32.4@master
  - 3.31.5@release-26.05
  - 3.32.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599401
