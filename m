From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calico FlexVolume driver pod UID path traversal allows container escape to the host
Date: Tue, 08 Dec 2026 14:15:43 +0000
Message-ID: <599337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599337
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3855)

## [CVE-2026-129109](https://tracker.security.nixos.org/suggestions/by-id/85257) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129109))

**9.4 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:H/SI:H/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**Calico FlexVolume driver pod UID path traversal allows container escape to the host**
Calico installations managed by the Tigera Operator install a FlexVolume driver (nodeagent~uds/uds) on every Linux node by default, and the kubelet runs this driver as root on the host whenever a pod mounts a volume that uses it. The driver read the pod UID, pod name, namespace and service account from the volume options supplied with the mount request, and used the pod UID as a component of host filesystem paths without validating it. Kubernetes reserves those option keys for the kubelet, but the driver matched option keys by case-folding, so a pod creator could supply the values through an alternate spelling of a reserved key that the Kubernetes API server does not recognize as reserved. A user who can create pods in a namespace that does not enforce the Pod Security Standards restricted profile could therefore set a pod UID containing path traversal sequences and cause the driver to bind-mount a host directory of their choice, including the node's root filesystem, read-write into their pod. This allows escape from the container to root on the node. If the pod is scheduled on a control-plane node, the attacker can also read the cluster administrator credentials and the cluster CA private key, leading to full cluster compromise. The same weakness lets the pod cause a root-owned file to be written outside the driver's own directories, and choose the pod name, namespace and service account that the driver records as the workload's identity.

### References

- https://github.com/tigera/operator/pull/5380 (`patch`)
- https://github.com/tigera/operator/pull/5382 (`patch`)
- https://github.com/tigera/operator/pull/5383 (`patch`)
- https://github.com/tigera/operator/pull/5384 (`patch`)
- https://github.com/projectcalico/calico/pull/14506 (`patch`)
- https://github.com/projectcalico/calico/pull/14507 (`patch`)
- https://github.com/projectcalico/calico/pull/14508 (`patch`)
- https://github.com/projectcalico/calico/pull/14509 (`patch`)
- https://www.tigera.io/security-bulletins/tta-2026-009/ (`vendor-advisory`)

## Affected packages

- `calico-pod2daemon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calico-pod2daemon+in%3Atitle))
  - 3.32.4@master
  - 3.31.5@release-26.05
  - 3.32.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599337
