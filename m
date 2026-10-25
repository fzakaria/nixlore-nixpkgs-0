From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.twisted: security issues < 26.10.0rc1
Date: Sun, 25 Oct 2026 08:27:08 +0000
Message-ID: <578674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578674
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3174)

## [CVE-2026-83813](https://tracker.security.nixos.org/suggestions/by-id/60466) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-83813))

**3.1 LOW** | CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Twisted: DNS Response Spoofing in twisted.names Due to Missing Source Address Validation**
Twisted is an event-based framework for internet applications, supporting Python 3.6+. Prior to 26.10.0rc1, twisted.names.dns.DNSDatagramProtocol accepts a UDP DNS response for a pending query when its 16-bit transaction ID matches but does not verify that the response came from the queried host and port. An attacker able to deliver a packet to the resolver's listening port with the correct transaction ID can inject a forged answer. The standard twisted.names.client.Resolver uses a new random source port for each query, increasing off-path attack complexity, while applications that reuse a DNSDatagramProtocol instance expose only the transaction-ID search space after the first query. A successful forgery can redirect hostname resolution and enable mail interception, server-side request forgery, or man-in-the-middle positioning. This issue is fixed in version 26.10.0rc1.

### References

- [https://github.com/twisted/twisted/security/advisories/GHSA-jj36-9pvh-vj5r](https://github.com/twisted/twisted/security/advisories/GHSA-jj36-9pvh-vj5r) (`x_refsource_CONFIRM`)
- [https://github.com/twisted/twisted/pull/12700](https://github.com/twisted/twisted/pull/12700) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/commit/b53e1c3477c209b5609a1c74cf9e48373b5879ac](https://github.com/twisted/twisted/commit/b53e1c3477c209b5609a1c74cf9e48373b5879ac) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1](https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1) (`x_refsource_MISC`)

## [CVE-2026-115774](https://tracker.security.nixos.org/suggestions/by-id/60672) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115774))

**4.9 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Twisted: Denial of Service in the Twisted IMAP4 Server via a Negative Literal Size in SEARCH**
Twisted is an event-based framework for internet applications, supporting Python 3.6+. Prior to 26.10.0rc1, twisted.mail.imap4.IMAP4Server reaches twisted.mail.imap4.parseNestedParens with a negative literal size in an authenticated SEARCH command after the client enters the selected mailbox state. The negative size moves the parser cursor below zero, and Python's negative indexing prevents the synchronous scanning loop from terminating. The loop freezes the single-threaded reactor, stopping other IMAP connections and any SMTP or POP3 services hosted in the same process until restart. This issue is fixed in version 26.10.0rc1.

### References

- [https://github.com/twisted/twisted/security/advisories/GHSA-2qrf-pqgx-qh9v](https://github.com/twisted/twisted/security/advisories/GHSA-2qrf-pqgx-qh9v) (`x_refsource_CONFIRM`)
- [https://github.com/twisted/twisted/pull/12764](https://github.com/twisted/twisted/pull/12764) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/commit/3d125548bcbe955007cb97f480bb699a5e074741](https://github.com/twisted/twisted/commit/3d125548bcbe955007cb97f480bb699a5e074741) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1](https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1) (`x_refsource_MISC`)

## [CVE-2026-115778](https://tracker.security.nixos.org/suggestions/by-id/60785) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115778))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Twisted: Unauthenticated Remote Denial of Service in the Twisted conch Telnet Transport via an Unbounded Subnegotiation Buffer**
Twisted is an event-based framework for internet applications, supporting Python 3.6+. Prior to 26.10.0rc1, twisted.conch.telnet.Telnet.dataReceived appends every byte received after IAC SB to a persistent subnegotiation buffer until IAC SE is received, without applying a maximum length. Telnet option negotiation occurs before authentication, so an unauthenticated peer can omit the terminator and continuously grow the buffer. The resulting memory exhaustion can terminate the process and every service it hosts. This issue is fixed in version 26.10.0rc1.

### References

- [https://github.com/twisted/twisted/security/advisories/GHSA-cwm5-jh59-mwxr](https://github.com/twisted/twisted/security/advisories/GHSA-cwm5-jh59-mwxr) (`x_refsource_CONFIRM`)
- [https://github.com/twisted/twisted/pull/12750](https://github.com/twisted/twisted/pull/12750) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/commit/073ba878c6c07d569cb61abc5ae76d46eff1b529](https://github.com/twisted/twisted/commit/073ba878c6c07d569cb61abc5ae76d46eff1b529) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/commit/5d91cc66a3591faba758a80a1479e0103602facc](https://github.com/twisted/twisted/commit/5d91cc66a3591faba758a80a1479e0103602facc) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1](https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1) (`x_refsource_MISC`)

## [CVE-2026-115775](https://tracker.security.nixos.org/suggestions/by-id/60795) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115775))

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

**Twisted: Unauthenticated Remote Denial of Service in the Twisted words domish XML Element Stream via an Unbounded Element Tree**
Twisted is an event-based framework for internet applications, supporting Python 3.6+. Prior to 26.10.0rc1, the twisted.words.xish.domish ExpatElementStream parser allows an unauthenticated remote peer to keep a container element open while continuously adding child elements. The parser retains the unfinished stanza as an in-memory tree without a byte or element-count limit, and XMPP pre-authentication stream parsing exposes this behavior before credentials are accepted. A single connection can therefore exhaust server memory and terminate the process. This issue is fixed in version 26.10.0rc1.

### References

- [https://github.com/twisted/twisted/security/advisories/GHSA-3476-c5c2-fr73](https://github.com/twisted/twisted/security/advisories/GHSA-3476-c5c2-fr73) (`x_refsource_CONFIRM`)
- [https://github.com/twisted/twisted/pull/12751](https://github.com/twisted/twisted/pull/12751) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/commit/8873814bec8288e2466fad4d2c4d64039beb88b0](https://github.com/twisted/twisted/commit/8873814bec8288e2466fad4d2c4d64039beb88b0) (`x_refsource_MISC`)
- [https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1](https://github.com/twisted/twisted/releases/tag/twisted-26.10.0rc1) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.twisted` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.twisted+in%3Atitle+-%3E+in%3Atitle))
  - 26.4.0@master
  - 25.5.0@release-26.05
- `python314Packages.twisted` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.twisted+in%3Atitle+-%3E+in%3Atitle))
  - 26.4.0@master
  - 25.5.0@release-26.05
- `python314Packages.pytest-twisted` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pytest-twisted+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.3@master
  - 1.14.3@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578674
