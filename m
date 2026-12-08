From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pairdrop: security issues <= 1.11.3
Date: Tue, 08 Dec 2026 14:04:36 +0000
Message-ID: <599286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599286
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3810)

## [CVE-2026-142300](https://tracker.security.nixos.org/suggestions/by-id/83350) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142300))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**PairDrop through 1.11.3 Prototype Pollution via __proto__ Public Room ID**
PairDrop through 1.11.3 contains a prototype pollution vulnerability in the server/ws-server.js signaling server that allows unauthenticated WebSocket clients to pollute Object.prototype by sending publicRoomId '__proto__' to the join-public-room handler. Attackers receive peer-joined events for every IP and pairing room, exposing 256-character room secrets that let them join victims' paired-device rooms and disrupt room membership.

### References

- https://github.com/schlagmichdoch/PairDrop/blob/v1.11.3/server/ws-server.js#L253-L266 (`technical-description`)
- https://github.com/schlagmichdoch/PairDrop/blob/v1.11.3/server/ws-server.js#L332-L348 (`technical-description`)
- https://github.com/schlagmichdoch/PairDrop/blob/v1.11.3/server/ws-server.js#L398-L414 (`technical-description`)
- [VulnCheck Advisory: PairDrop through 1.11.3 Prototype Pollution via __proto__ Public Room ID](https://www.vulncheck.com/advisories/pairdrop-through-1.11.3-prototype-pollution-via-proto-public-room-id) (`third-party-advisory`)

## [CVE-2026-142304](https://tracker.security.nixos.org/suggestions/by-id/83691) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142304))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**PairDrop through 1.11.3 Pairing Key Brute Force via Per-Connection Rate Limiting**
PairDrop through 1.11.3 contains a brute force vulnerability that allows unauthenticated remote attackers to guess 6-digit device pairing keys by bypassing per-connection rate limiting in server/peer.js. Attackers can open many parallel WebSocket connections sending pair-device-join attempts to obtain a room secret and join the victim's paired-device room to exchange files.

### References

- https://github.com/schlagmichdoch/PairDrop/blob/v1.11.3/server/peer.js#L34-L42 (`technical-description`)
- https://github.com/schlagmichdoch/PairDrop/blob/v1.11.3/server/ws-server.js#L202-L227 (`technical-description`)
- https://github.com/schlagmichdoch/PairDrop/blob/v1.11.3/server/ws-server.js#L290-L302 (`technical-description`)
- [VulnCheck Advisory: PairDrop through 1.11.3 Pairing Key Brute Force via Per-Connection Rate Limiting](https://www.vulncheck.com/advisories/pairdrop-through-1.11.3-pairing-key-brute-force-via-per-connection-rate-limiting) (`third-party-advisory`)

## Affected packages

- `pairdrop` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pairdrop+in%3Atitle))
  - 1.11.3@master
  - 1.11.2@release-26.05
  - 1.11.3@release-26.11

## Affected package maintainers

@diogotcorreia

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599286
