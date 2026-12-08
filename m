From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-ethereum through 1.17.10 Denial of Service via eth/72 GetCells Request Amplification
Date: Tue, 08 Dec 2026 14:10:45 +0000
Message-ID: <599313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599313
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3834)

## [CVE-2026-142157](https://tracker.security.nixos.org/suggestions/by-id/83841) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142157))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**go-ethereum through 1.17.10 Denial of Service via eth/72 GetCells Request Amplification**
go-ethereum through 1.17.10 contains a request amplification vulnerability in the answerGetCells handler that allows unauthenticated remote peers to exhaust resources using empty custody masks. Attackers can send small GetCells messages repeating a pooled blob transaction hash up to 4096 times, forcing repeated blob store disk reads and RLP decodes that consume CPU and disk.

### References

- https://github.com/ethereum/go-ethereum/commit/fd37587ac8f6933ab8d0fc6662c4ebe3e84d4533 (`technical-description`, `patch`)
- https://github.com/ethereum/go-ethereum/blob/v1.17.10/eth/protocols/eth/handlers.go#L742-L793 (`technical-description`)
- https://github.com/ethereum/go-ethereum/blob/v1.17.10/core/txpool/blobpool/blobpool.go#L1975-L2005 (`technical-description`)
- [VulnCheck Advisory: go-ethereum through 1.17.10 Denial of Service via eth/72 GetCells Request Amplification](https://www.vulncheck.com/advisories/go-ethereum-through-1.17.10-denial-of-service-via-eth-72-getcells-request-amplification) (`third-party-advisory`)

## Affected packages

- `go-ethereum` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+go-ethereum+in%3Atitle))
  - 1.17.11@master
  - 1.17.3@release-26.05
  - 1.17.10@release-26.11

## Affected package maintainers

@asymmetric, @RaghavSood

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599313
