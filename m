From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SeaweedFS before 4.42 SSRF via VolumeServer.FetchAndWriteNeedle Replica URLs
Date: Wed, 18 Nov 2026 22:24:40 +0000
Message-ID: <590119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590119
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3503)

## [CVE-2026-129851](https://tracker.security.nixos.org/suggestions/by-id/73101) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129851))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**SeaweedFS before 4.42 SSRF via VolumeServer.FetchAndWriteNeedle Replica URLs**
SeaweedFS before 4.42 contains a server-side request forgery vulnerability in the VolumeServer.FetchAndWriteNeedle gRPC method that allows unauthenticated attackers to bypass the incomplete CVE-2026-73080 fix. Attackers can supply crafted replicas[].url entries or an azure_endpoint to make the volume server send requests with controlled tokens and bodies to internal services and metadata addresses.

### References

- [GitHub Security Advisory (GHSA-939f-xh28-2q48)](https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-939f-xh28-2q48) (`exploit`, `vendor-advisory`)
- https://github.com/seaweedfs/seaweedfs/commit/d713ab49f9c18f2188cdce2350f4ab95d19e2f17 (`patch`)
- https://github.com/seaweedfs/seaweedfs/commit/9125b9c835f356c5b32469fa86215125b0ef7932 (`patch`)
- [seaweedfs 4.42 Release Notes](https://github.com/seaweedfs/seaweedfs/releases/tag/4.42) (`release-notes`)
- https://github.com/seaweedfs/seaweedfs/blob/de34a1a87c02893507f961cda9574172ee5064e9/weed/server/volume_grpc_remote.go#L258-L287 (`technical-description`)
- [VulnCheck Advisory: SeaweedFS before 4.42 SSRF via VolumeServer.FetchAndWriteNeedle Replica URLs](https://www.vulncheck.com/advisories/seaweedfs-before-4.42-ssrf-via-volumeserver-fetchandwriteneedle-replica-urls) (`third-party-advisory`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `seaweedfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seaweedfs+in%3Atitle))
  - 4.53@master
  - 4.36@release-26.05

## Affected package maintainers

@cmacrae, @azahi, @wozeparrot

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590119
