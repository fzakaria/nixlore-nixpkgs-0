From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mcp-proxy 0.10.0 before 0.13.3 Credential Exposure via Transport Diagnostic Logs
Date: Tue, 08 Dec 2026 14:20:21 +0000
Message-ID: <599354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599354
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3867)

## [CVE-2026-144950](https://tracker.security.nixos.org/suggestions/by-id/85413) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144950))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**mcp-proxy 0.10.0 before 0.13.3 Credential Exposure via Transport Diagnostic Logs**
mcp-proxy from 0.10.0 before 0.13.3 contains an information exposure vulnerability that logs credentials and MCP session data in clear text through httpx_client.py transport diagnostics at default INFO level. Local users or processes with log read access can recover upstream credentials from unmasked headers, URL userinfo or query strings, plus SSE session IDs and MCP message payloads.

### References

- [mcp-proxy v0.13.3 Release Notes](https://github.com/sparfenyuk/mcp-proxy/releases/tag/v0.13.3) (`release-notes`)
- [GitHub Security Advisory (GHSA-4h57-262x-9x24)](https://github.com/sparfenyuk/mcp-proxy/security/advisories/GHSA-4h57-262x-9x24) (`vendor-advisory`)
- https://github.com/sparfenyuk/mcp-proxy/commit/954b46174051c2f8e5de5201058421ac8b1db1dc (`patch`)
- https://github.com/sparfenyuk/mcp-proxy/blob/v0.13.2/src/mcp_proxy/httpx_client.py#L83-L100 (`technical-description`)
- [VulnCheck Advisory: mcp-proxy 0.10.0 before 0.13.3 Credential Exposure via Transport Diagnostic Logs](https://www.vulncheck.com/advisories/mcp-proxy-0.10.0-before-0.13.3-credential-exposure-via-transport-diagnostic-logs) (`third-party-advisory`)

## Affected packages

- `mcp-proxy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mcp-proxy+in%3Atitle))
  - 0.13.0@master
  - 0.10.0@release-26.05
  - 0.13.0@release-26.11

## Affected package maintainers

@Keyruu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599354
