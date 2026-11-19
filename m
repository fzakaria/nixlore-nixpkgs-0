From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containerd CRI ExecSync Goroutine Leak Leading to Node-Level Denial of Service
Date: Thu, 19 Nov 2026 10:52:31 +0000
Message-ID: <590348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590348
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3516)

## [CVE-2026-53495](https://tracker.security.nixos.org/suggestions/by-id/38371) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-53495))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**containerd CRI ExecSync Goroutine Leak Leading to Node-Level Denial of Service**
containerd is an open-source container runtime. Prior to 1.7.35, 2.0.12, 2.2.8, and 2.3.5, containerd on Linux with the CRI plugin enabled can indefinitely block the drainExecSyncIO goroutine in internal/cri/server/container_execsync.go when CRI ExecSync is used by exec probes or lifecycle hooks that launch long-lived background child processes retaining standard input and output pipes. The input and output drain phase has no default timeout and did not stop when the request context was canceled, so repeated ExecSync invocations can accumulate blocked goroutines and host memory. The resulting resource exhaustion can cause the OOM killer to terminate containerd, leaving the container runtime unavailable until restart. Deployments not using containerd's CRI implementation and containers not running on Linux are not affected. This issue is fixed in versions 1.7.35, 2.0.12, 2.2.8, and 2.3.5.

### References

- [https://github.com/containerd/containerd/security/advisories/GHSA-7jxh-36q5-gcqv](https://github.com/containerd/containerd/security/advisories/GHSA-7jxh-36q5-gcqv) (`x_refsource_CONFIRM`)
- [https://github.com/containerd/containerd/commit/22ccf4314d1fe0834f8e28f10d37d5305ef9880c](https://github.com/containerd/containerd/commit/22ccf4314d1fe0834f8e28f10d37d5305ef9880c) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/commit/5a2a3a759b0d2ad8c821b33c3afc20890daf6d81](https://github.com/containerd/containerd/commit/5a2a3a759b0d2ad8c821b33c3afc20890daf6d81) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/commit/9ec55f024041d0641f6d79841e45c8781141ddaa](https://github.com/containerd/containerd/commit/9ec55f024041d0641f6d79841e45c8781141ddaa) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/commit/eebea8c4c912f44b656c8295c9e6607a19b76650](https://github.com/containerd/containerd/commit/eebea8c4c912f44b656c8295c9e6607a19b76650) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/commit/ff39a972369e2f12fae561a58d658bbf8f2bc318](https://github.com/containerd/containerd/commit/ff39a972369e2f12fae561a58d658bbf8f2bc318) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/releases/tag/v2.0.12](https://github.com/containerd/containerd/releases/tag/v2.0.12) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/releases/tag/v2.2.8](https://github.com/containerd/containerd/releases/tag/v2.2.8) (`x_refsource_MISC`)
- [https://github.com/containerd/containerd/releases/tag/v2.3.5](https://github.com/containerd/containerd/releases/tag/v2.3.5) (`x_refsource_MISC`)

## Affected packages

- `containerd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+containerd+in%3Atitle))
  - 2.4.1@master
  - 2.3.3@release-26.05

## Affected package maintainers

@getchoo, @vdemeester

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590348
