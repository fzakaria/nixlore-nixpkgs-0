From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CrateDB through 6.5.2 Information Disclosure via Blob HTTP Redirect
Date: Tue, 08 Dec 2026 14:10:57 +0000
Message-ID: <599317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599317
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3837)

## [CVE-2026-142178](https://tracker.security.nixos.org/suggestions/by-id/83673) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142178))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**CrateDB through 6.5.2 Information Disclosure via Blob HTTP Redirect**
CrateDB through 6.5.2 contains an information disclosure vulnerability in HttpBlobHandler.handleBlobRequest that issues a redirect before checking DQL or DML privileges on blob tables. Authenticated users without privileges can send GET, HEAD, or PUT requests to receive 307 redirects that confirm blob table existence and reveal internal node HTTP addresses.

### References

- https://github.com/crate/crate/blob/6.5.2/server/src/main/java/io/crate/blob/BlobService.java#L95-L123 (`technical-description`)
- [VulnCheck Advisory: CrateDB through 6.5.2 Information Disclosure via Blob HTTP Redirect](https://www.vulncheck.com/advisories/cratedb-through-6.5.2-information-disclosure-via-blob-http-redirect) (`third-party-advisory`)
- https://github.com/crate/crate/blob/6.5.2/server/src/main/java/io/crate/protocols/http/HttpBlobHandler.java#L118-L138 (`technical-description`)
- https://github.com/crate/crate/blob/6.5.2/server/src/main/java/io/crate/protocols/http/HttpBlobHandler.java#L206-L227 (`technical-description`)

## Affected packages

- `cratedb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cratedb+in%3Atitle))
  - 5.9.6@master
  - 5.9.6@release-26.05
  - 5.9.6@release-26.11

## Affected package maintainers

@pluiedev

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599317
