From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nats-server: security issues < 2.14.3
Date: Thu, 09 Jul 2026 08:52:40 +0000
Message-ID: <539867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539867
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2097)

## [CVE-2026-58207](https://nvd.nist.gov/vuln/detail/CVE-2026-58207)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**NATS Server: Remote crash via integer overflow in Connz pagination**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.12, a client able to send account-scoped connection monitoring requests could crash the server by supplying Connz pagination Offset and Limit values that overflowed internal arithmetic before the response window was safely bounded. This issue is fixed in versions 2.14.3 and 2.12.12.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-q59r-vq66-pxc2](https://github.com/nats-io/nats-server/security/advisories/GHSA-q59r-vq66-pxc2) (`x_refsource_CONFIRM`)
- [https://github.com/nats-io/nats-server/commit/2ae047139e37a38cb01e259a67909e7a39fa38e9](https://github.com/nats-io/nats-server/commit/2ae047139e37a38cb01e259a67909e7a39fa38e9) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/commit/894d9411927681d66ce349bf1afe49608dc0c1a3](https://github.com/nats-io/nats-server/commit/894d9411927681d66ce349bf1afe49608dc0c1a3) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.12.12](https://github.com/nats-io/nats-server/releases/tag/v2.12.12) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.14.3](https://github.com/nats-io/nats-server/releases/tag/v2.14.3) (`x_refsource_MISC`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

## [CVE-2026-58214](https://nvd.nist.gov/vuln/detail/CVE-2026-58214)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**NATS Server: MQTT subscribe ACL bypass via $MQTT.deliver.pubrel prefix (incomplete fix for CVE-2026-33217)**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.12, an authenticated MQTT client could subscribe to the internal $MQTT.deliver.pubrel subject family, bypassing configured subscribe permissions and exposing MQTT QoS2 protocol metadata for sessions in the account. This issue is fixed in versions 2.14.3 and 2.12.12.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-4g68-3pwx-5vfj](https://github.com/nats-io/nats-server/security/advisories/GHSA-4g68-3pwx-5vfj) (`x_refsource_CONFIRM`)
- [https://github.com/nats-io/nats-server/commit/297b166be60fe13144084eed4b25201ead03204a](https://github.com/nats-io/nats-server/commit/297b166be60fe13144084eed4b25201ead03204a) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/commit/34b09657bb596d5f850eaa5cfc97ea6b2f989a97](https://github.com/nats-io/nats-server/commit/34b09657bb596d5f850eaa5cfc97ea6b2f989a97) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.12.12](https://github.com/nats-io/nats-server/releases/tag/v2.12.12) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.14.3](https://github.com/nats-io/nats-server/releases/tag/v2.14.3) (`x_refsource_MISC`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

## [CVE-2026-58211](https://nvd.nist.gov/vuln/detail/CVE-2026-58211)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**NATS Server: `no_auth_user` pre-CONNECT fast path bypasses user connection restrictions**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.12, a client could be registered as the configured no_auth_user through a parser path used when the first client operation was not CONNECT, bypassing user-level connection restrictions such as allowed_connection_types or proxy_required that normal authentication would apply. This issue is fixed in versions 2.14.3 and 2.12.12.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-hmmp-q8cx-v964](https://github.com/nats-io/nats-server/security/advisories/GHSA-hmmp-q8cx-v964) (`x_refsource_CONFIRM`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

## [CVE-2026-58209](https://nvd.nist.gov/vuln/detail/CVE-2026-58209)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**NATS Server: MQTT retained and QoS replay bypass subscribe deny filters**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.12, MQTT retained message delivery and QoS1+ durable replay could deliver messages whose original topics matched a subscriber configured subscribe deny rule because these delivery paths did not consistently recheck the concrete original topic before sending the MQTT PUBLISH to the subscriber. This issue is fixed in versions 2.14.3 and 2.12.12.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-7qmq-8cc4-hxwg](https://github.com/nats-io/nats-server/security/advisories/GHSA-7qmq-8cc4-hxwg) (`x_refsource_CONFIRM`)
- [https://github.com/nats-io/nats-server/commit/181b1f51f40b9954c57e9d478e051fb257679356](https://github.com/nats-io/nats-server/commit/181b1f51f40b9954c57e9d478e051fb257679356) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/commit/1c429b6fdc5afd4188cc5faf1127f6334896cd87](https://github.com/nats-io/nats-server/commit/1c429b6fdc5afd4188cc5faf1127f6334896cd87) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.12.12](https://github.com/nats-io/nats-server/releases/tag/v2.12.12) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.14.3](https://github.com/nats-io/nats-server/releases/tag/v2.14.3) (`x_refsource_MISC`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

## [CVE-2026-58254](https://nvd.nist.gov/vuln/detail/CVE-2026-58254)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**NATS Server: Incomplete fix for CVE-2026-33249: Leaf node connections bypass Nats-Trace-Dest permission check**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.8, message trace destination checks were applied to ordinary client connections but not consistently to messages arriving through leafnode connections, allowing a leafnode operator to send trace events to subjects that would not otherwise be permitted and to use trace-only behavior to prevent normal delivery or storage of affected messages. This issue is fixed in versions 2.14.3 and 2.12.8.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-p3j5-5hrq-p75h](https://github.com/nats-io/nats-server/security/advisories/GHSA-p3j5-5hrq-p75h) (`x_refsource_CONFIRM`)
- [https://github.com/nats-io/nats-server/commit/cbe845932980b71563efac5cfa4cc751c88936cd](https://github.com/nats-io/nats-server/commit/cbe845932980b71563efac5cfa4cc751c88936cd) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.12.8](https://github.com/nats-io/nats-server/releases/tag/v2.12.8) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.14.3](https://github.com/nats-io/nats-server/releases/tag/v2.14.3) (`x_refsource_MISC`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

## [CVE-2026-58210](https://nvd.nist.gov/vuln/detail/CVE-2026-58210)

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

**NATS Server: MQTT partial CONNECT packets can exhaust pre-auth memory**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.12, an unauthenticated MQTT client could cause the server to retain large incomplete MQTT CONNECT packets before authentication completed, consuming server memory while the parser waited for the advertised MQTT packet length. This issue is fixed in versions 2.14.3 and 2.12.12.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-r72h-j7qq-v6qg](https://github.com/nats-io/nats-server/security/advisories/GHSA-r72h-j7qq-v6qg) (`x_refsource_CONFIRM`)
- [https://github.com/nats-io/nats-server/commit/bce9ef39469e610aeddb819194ceb7f7edfc0861](https://github.com/nats-io/nats-server/commit/bce9ef39469e610aeddb819194ceb7f7edfc0861) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/commit/e016e47bbf70304945f2ae9dc397e4862adefaf5](https://github.com/nats-io/nats-server/commit/e016e47bbf70304945f2ae9dc397e4862adefaf5) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.12.12](https://github.com/nats-io/nats-server/releases/tag/v2.12.12) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.14.3](https://github.com/nats-io/nats-server/releases/tag/v2.14.3) (`x_refsource_MISC`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

## [CVE-2026-58208](https://nvd.nist.gov/vuln/detail/CVE-2026-58208)

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**NATS Server: MQTT-over-WebSocket Path Can Crash WebSocket-Only JetStream Servers Before MQTT Is Enabled**
NATS Server is a high-performance server for NATS.io, the cloud and edge native messaging system. Prior to 2.14.3 and 2.12.12, a WebSocket listener could route requests for the MQTT-over-WebSocket path into MQTT handling even when MQTT was not configured, allowing an unauthenticated client with access to the WebSocket listener to reach uninitialized MQTT state and crash the server process. This issue is fixed in versions 2.14.3 and 2.12.12.

### References

- [https://github.com/nats-io/nats-server/security/advisories/GHSA-p957-7v2w-g93g](https://github.com/nats-io/nats-server/security/advisories/GHSA-p957-7v2w-g93g) (`x_refsource_CONFIRM`)
- [https://github.com/nats-io/nats-server/commit/73b3dd9a5ea0fa7bf08b702338676355b29b5fb4](https://github.com/nats-io/nats-server/commit/73b3dd9a5ea0fa7bf08b702338676355b29b5fb4) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/commit/837536b98b3a9280b993282155ff2bdd3ca38c30](https://github.com/nats-io/nats-server/commit/837536b98b3a9280b993282155ff2bdd3ca38c30) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.12.12](https://github.com/nats-io/nats-server/releases/tag/v2.12.12) (`x_refsource_MISC`)
- [https://github.com/nats-io/nats-server/releases/tag/v2.14.3](https://github.com/nats-io/nats-server/releases/tag/v2.14.3) (`x_refsource_MISC`)

### Affected packages

- `nats-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nats-server+in%3Atitle+-%3E+in%3Atitle))
  - 2.14.1@nixos-26.05
  - 2.14.2@nixos-unstable
Affected package maintainers: cc @swdunlop, @derekcollison

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539867
