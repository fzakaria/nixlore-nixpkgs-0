From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teleport 15.4.0 before 17.7.30 and 18.x before 18.11.3 Unauthenticated Proxy Crash via Oversized WebSocket Frame
Date: Tue, 08 Dec 2026 16:03:35 +0000
Message-ID: <599444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599444
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3912)

## [CVE-2026-144489](https://tracker.security.nixos.org/suggestions/by-id/86227) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144489))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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

**Teleport 15.4.0 before 17.7.30 and 18.x before 18.11.3 Unauthenticated Proxy Crash via Oversized WebSocket Frame**
Teleport 15.4.0 before 17.7.30 and 18.x before 18.11.3 contain an uncontrolled memory allocation vulnerability in websocketALPNServerConn.readLocked() in lib/web/conn_upgrade.go that reads each frame on the unauthenticated /webapi/connectionupgrade WebSocket endpoint with gobwas/ws ReadFrame, which allocates a buffer of the payload length declared in the frame header before any payload is received. Remote unauthenticated attackers can send a WebSocket frame header declaring an oversized payload to make the Proxy Service allocate excessive memory or panic, crashing the process.

### References

- https://github.com/gravitational/teleport
- https://github.com/gravitational/teleport/commit/0ca5538d9a6d74cef7854307fd80fa697286da3f
- https://github.com/gravitational/teleport/commit/666aac97e2969bccd66a68edb7ba74cd4d5f0bd1
- https://github.com/gravitational/teleport/commit/a44b88a2c2f163c8a697b5d6a97cbcb499d6d1ff

## Affected packages

- `teleport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport+in%3Atitle))
  - 18.10.0@master
  - 18.10.0@release-26.05
  - 18.10.0@release-26.11
- `teleport_17` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport_17+in%3Atitle))
  - 17.7.26@release-26.05
- `teleport_18` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport_18+in%3Atitle))
  - 18.10.0@master
  - 18.10.0@release-26.05
  - 18.10.0@release-26.11

## Affected package maintainers

@andersk, @sigma, @justinas, @tomberek, @techknowlogick, @arianvp, @JuliusFreudenberger

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599444
