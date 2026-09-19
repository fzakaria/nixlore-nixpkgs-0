From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suricata: security issues < 8.0.6
Date: Sat, 19 Sep 2026 10:00:05 +0000
Message-ID: <564865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564865
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2666)

## [CVE-2026-57226](https://nvd.nist.gov/vuln/detail/CVE-2026-57226)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Suricata swf: heap buffer overflow in SWF decompression depth handling**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to 7.0.17 and 8.0.6, HTTP SWF decompression with the non-default swf-decompression feature and an unsafe decompress-depth can use the configured depth when allocating in src/util-file-decompression.c instead of limiting the allocation to the Flash file's actual data requirement. A crafted SWF response can therefore trigger an integer-related heap buffer overflow and crash Suricata; the default disabled feature and default depth are not affected. This issue is fixed in versions 8.0.6 and 7.0.17.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-p33j-r48q-3jcf](https://github.com/OISF/suricata/security/advisories/GHSA-p33j-r48q-3jcf) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15704](https://github.com/OISF/suricata/pull/15704) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/82af0aeb7cec39e206a9ca96c4966425eddeaa74](https://github.com/OISF/suricata/commit/82af0aeb7cec39e206a9ca96c4966425eddeaa74) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/b63224871b0f8b0b1f7b8c22d05ba8a5c5f69fbb](https://github.com/OISF/suricata/commit/b63224871b0f8b0b1f7b8c22d05ba8a5c5f69fbb) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/d9fae18432501674338e28bd33e35788c95d4a98](https://github.com/OISF/suricata/commit/d9fae18432501674338e28bd33e35788c95d4a98) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-7.0.17](https://github.com/OISF/suricata/releases/tag/suricata-7.0.17) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8642](https://redmine.openinfosecfoundation.org/issues/8642) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-71418](https://nvd.nist.gov/vuln/detail/CVE-2026-71418)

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

**Suricata doh2: crafted HTTP/2 DATA frames can cause quadratic CPU consumption**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, DNS-over-HTTP/2 processing in rust/src/http2/http2.rs retains previously processed HTTP/2 DATA frame contents instead of clearing the internal buffer. Multiple DATA frames with the EndOfStream flag set can grow the buffer to its 65 KiB limit while causing all prior contents to be processed again, producing quadratic CPU complexity, degraded packet processing, loss of monitoring visibility, or denial of service. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-xjgq-3qw4-jp5f](https://github.com/OISF/suricata/security/advisories/GHSA-xjgq-3qw4-jp5f) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/1731805967edf5d31448db2ae43cf72c6cf46c11](https://github.com/OISF/suricata/commit/1731805967edf5d31448db2ae43cf72c6cf46c11) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/26c26dea84f00de95151a0e16d21c1fcafac9648](https://github.com/OISF/suricata/commit/26c26dea84f00de95151a0e16d21c1fcafac9648) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8725](https://redmine.openinfosecfoundation.org/issues/8725) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-63450](https://nvd.nist.gov/vuln/detail/CVE-2026-63450)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Suricata ftp: RETR/STOR before PORT/PASV can disable further IDS app-layer detection**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to 8.0.6, the FTP parser in src/app-layer-ftp.c treats a RETR or STOR command sent before PORT or PASV negotiation as a fatal application-layer error instead of a recoverable protocol event. The fatal state disables FTP application-layer parsing for the remainder of the TCP flow, so later commands can evade parser-dependent rules and logging; IPS mode instead drops the flow. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-56wx-7hqh-wfgr](https://github.com/OISF/suricata/security/advisories/GHSA-56wx-7hqh-wfgr) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15704](https://github.com/OISF/suricata/pull/15704) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/52490b8c26909772801afed98df63a6d62f3af18](https://github.com/OISF/suricata/commit/52490b8c26909772801afed98df63a6d62f3af18) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/feb0ff91159cea474a983adf92e4b56fb16e4ffc](https://github.com/OISF/suricata/commit/feb0ff91159cea474a983adf92e4b56fb16e4ffc) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8659](https://redmine.openinfosecfoundation.org/issues/8659) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-57225](https://nvd.nist.gov/vuln/detail/CVE-2026-57225)

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Suricata datasets: NULL pointer dereference in JSON/NDJSON dataset loading**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, src/datasets-context-json.c assumes that a configured JSON or NDJSON dataset value_key resolves to a string. A trusted or untrusted dataset or rule feed containing a non-string value for that key can cause a NULL pointer dereference during startup, configuration test mode, or rule reload, crashing Suricata before traffic processing. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-vqqx-88xw-qqvc](https://github.com/OISF/suricata/security/advisories/GHSA-vqqx-88xw-qqvc) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15699](https://github.com/OISF/suricata/pull/15699) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/3ca2ed25a324597a85a2ab11595c3b0689468ea5](https://github.com/OISF/suricata/commit/3ca2ed25a324597a85a2ab11595c3b0689468ea5) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/bd3293aca714f5d090b73e7d9be0e5cd7e3f5f53](https://github.com/OISF/suricata/commit/bd3293aca714f5d090b73e7d9be0e5cd7e3f5f53) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8624](https://redmine.openinfosecfoundation.org/issues/8624) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-63449](https://nvd.nist.gov/vuln/detail/CVE-2026-63449)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Suricata sip: large SIP message bodies can evade detection with frame keyword**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, the SIP parser in rust/src/sip/parser.rs stores request and response body lengths in 16-bit fields. A SIP body larger than 65,536 bytes can truncate the length and prevent frame:request.body or frame:response.body from exposing the complete body to inspection, allowing content in the omitted portion to evade frame-based detection. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-prqx-q74v-wxhv](https://github.com/OISF/suricata/security/advisories/GHSA-prqx-q74v-wxhv) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15807](https://github.com/OISF/suricata/pull/15807) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/499995bf0e5eab34b647ec1024ce65d72c411816](https://github.com/OISF/suricata/commit/499995bf0e5eab34b647ec1024ce65d72c411816) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/6f87930aff1e2294e46289cb9cbf4d96d79a209a](https://github.com/OISF/suricata/commit/6f87930aff1e2294e46289cb9cbf4d96d79a209a) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8582](https://redmine.openinfosecfoundation.org/issues/8582) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-57229](https://nvd.nist.gov/vuln/detail/CVE-2026-57229)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Suricata smtp/mime: incomplete state reset allows detection bypass**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, the SMTP MIME parser in rust/src/mime/smtp.rs does not fully reset state when processing Content-Type: message/rfc822 encapsulation. An outer MIME part's encoding or filename state can leak into the inner message, allowing crafted mail to evade detections based on file.data, file.name, or extracted URLs when SMTP MIME decoding is enabled. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-ph5p-pm8r-m355](https://github.com/OISF/suricata/security/advisories/GHSA-ph5p-pm8r-m355) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/4985eb9daea2f765b6ef59a58fa02e5c71c0a77c](https://github.com/OISF/suricata/commit/4985eb9daea2f765b6ef59a58fa02e5c71c0a77c) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/c0215c7e175b0000ef8450928dd1f3453c48379b](https://github.com/OISF/suricata/commit/c0215c7e175b0000ef8450928dd1f3453c48379b) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8649](https://redmine.openinfosecfoundation.org/issues/8649) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-71855](https://nvd.nist.gov/vuln/detail/CVE-2026-71855)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Suricata flow: IPv4/IPv6 hash collision can reuse wrong flow state**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to 7.0.17 and 8.0.6, src/flow-hash.c can treat an IPv4 and IPv6 flow as equal without comparing the IP family when their raw address words, ports, protocol, VLAN, recursion level, live device, and hash bucket align. An IPv6 packet can therefore reuse IPv4 flow state or the reverse, causing incorrect flowbit state, detection bypass, or IP-only bypass. This issue is fixed in versions 8.0.6 and 7.0.17.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-fvwh-wjcq-2586](https://github.com/OISF/suricata/security/advisories/GHSA-fvwh-wjcq-2586) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/181b3b2fdd1fe87e4534de4fc79e29a083ef125f](https://github.com/OISF/suricata/commit/181b3b2fdd1fe87e4534de4fc79e29a083ef125f) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/4e2f23d031fbcfd72883bacd3d723c9874f23701](https://github.com/OISF/suricata/commit/4e2f23d031fbcfd72883bacd3d723c9874f23701) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/bc41dcc854e24487d3786ce578a8a86a8350ab20](https://github.com/OISF/suricata/commit/bc41dcc854e24487d3786ce578a8a86a8350ab20) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-7.0.17](https://github.com/OISF/suricata/releases/tag/suricata-7.0.17) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8558](https://redmine.openinfosecfoundation.org/issues/8558) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-63451](https://nvd.nist.gov/vuln/detail/CVE-2026-63451)

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Suricata detect: frame rules without content and with transform can cause heap buffer overflow during rule load**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, a locally supplied detection rule that combines frame inspection without content and a transformed match without content can make src/detect-engine-prefilter.c select multiple non-prefilter frame engines while preparing signatures for non-prefilter inspection. Loading the crafted rule, including in test mode, can trigger a heap buffer overflow and crash Suricata; network traffic alone cannot reach the flaw. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-6qwq-j83r-qp34](https://github.com/OISF/suricata/security/advisories/GHSA-6qwq-j83r-qp34) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15807](https://github.com/OISF/suricata/pull/15807) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/5449ae170bfce213907d9bab87143a59774ed48f](https://github.com/OISF/suricata/commit/5449ae170bfce213907d9bab87143a59774ed48f) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/d62acf5d75a61b76b16815e773408852f41b1975](https://github.com/OISF/suricata/commit/d62acf5d75a61b76b16815e773408852f41b1975) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8590](https://redmine.openinfosecfoundation.org/issues/8590) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-57224](https://nvd.nist.gov/vuln/detail/CVE-2026-57224)

**6.5 MEDIUM** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Suricata dhcp: unbounded transactions in unidirectional traffic can lead to resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, the DHCP parser in rust/src/dhcp/dhcp.rs creates stateless transactions without recording their packet direction with AppLayerTxData::for_direction(), so a sensor that observes only one direction cannot mark the unseen direction inspected or free completed transactions. The RDP parser in rust/src/rdp/rdp.rs has the same direction-state defect. The per-flow transaction list can grow without bound and cleanup repeatedly scans it, causing increasing CPU and memory consumption and eventual denial of service. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-m2vc-g65c-ph7m](https://github.com/OISF/suricata/security/advisories/GHSA-m2vc-g65c-ph7m) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15740](https://github.com/OISF/suricata/pull/15740) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/3f86c56c800392ede5cfaf7a944a431fd8445c55](https://github.com/OISF/suricata/commit/3f86c56c800392ede5cfaf7a944a431fd8445c55) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/5af13e3eb06be0387da8703b611c5ce932245c59](https://github.com/OISF/suricata/commit/5af13e3eb06be0387da8703b611c5ce932245c59) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/bac8a69ca48c14582d39a244a87edad44751ebe1](https://github.com/OISF/suricata/commit/bac8a69ca48c14582d39a244a87edad44751ebe1) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/ef035c7603293a10c5ad087e3d20b05f75236144](https://github.com/OISF/suricata/commit/ef035c7603293a10c5ad087e3d20b05f75236144) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8621](https://redmine.openinfosecfoundation.org/issues/8621) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-57227](https://nvd.nist.gov/vuln/detail/CVE-2026-57227)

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

**Suricata mqtt: unbounded resource consumption from repeated pubrec and pubrel messages**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 7.0.0 until 7.0.17 and 8.0.6, the MQTT parser in rust/src/mqtt/mqtt.rs permits repeated PUBREC or PUBREL messages to be appended to one transaction without a limit. Crafted MQTT traffic can grow transaction state indefinitely, consuming CPU and memory and causing slowdown or denial of service. This issue is fixed in versions 8.0.6 and 7.0.17.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-7h2h-hpj2-9w6p](https://github.com/OISF/suricata/security/advisories/GHSA-7h2h-hpj2-9w6p) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/03ba8a71d827dd36a0ceb512f45d2f440f260a3a](https://github.com/OISF/suricata/commit/03ba8a71d827dd36a0ceb512f45d2f440f260a3a) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/5cde93dea38533c9b225128ba9d54955997dc273](https://github.com/OISF/suricata/commit/5cde93dea38533c9b225128ba9d54955997dc273) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/c03666d261256df5a2d1f5800872da8a5addf6a5](https://github.com/OISF/suricata/commit/c03666d261256df5a2d1f5800872da8a5addf6a5) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-7.0.17](https://github.com/OISF/suricata/releases/tag/suricata-7.0.17) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8525](https://redmine.openinfosecfoundation.org/issues/8525) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-63446](https://nvd.nist.gov/vuln/detail/CVE-2026-63446)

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

**Suricata app-layer: passed flows can retain transactions, causing resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, AppLayerParserSetTransactionInspectId() in src/app-layer-parser.c uses an inverted guard and marks only already-inspected transactions as inspected. On flows passed by a pass rule or pass-the-flow exception policy, detection is skipped, so completed transactions remain unmarked, are never freed, and are repeatedly rescanned. The per-flow list can grow without bound with quadratic cleanup cost, causing CPU and memory exhaustion. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-gjwr-75gq-877m](https://github.com/OISF/suricata/security/advisories/GHSA-gjwr-75gq-877m) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/pull/15726](https://github.com/OISF/suricata/pull/15726) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/006e21c1ccc38c1c815e7945d54b4638cc5f0de8](https://github.com/OISF/suricata/commit/006e21c1ccc38c1c815e7945d54b4638cc5f0de8) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/60a83c62a1dfdfb589b2bad27fb7fc339fc964b7](https://github.com/OISF/suricata/commit/60a83c62a1dfdfb589b2bad27fb7fc339fc964b7) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8628](https://redmine.openinfosecfoundation.org/issues/8628) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-63448](https://nvd.nist.gov/vuln/detail/CVE-2026-63448)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Suricata smb: some SMB flows can cause resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to 7.0.17 and 8.0.6, the SMB parser can retain force-completed transactions on flows where Suricata sees payload in only one direction, including async-oneside flows, because cleanup waits for inspection in the unseen direction. The transaction creation paths in rust/src/smb can exceed the intended SMB_MAX_TX bound, and cleanup repeatedly scans the growing list. Sustained one-directional SMB traffic can therefore cause unbounded per-flow state and CPU and memory exhaustion. This issue is fixed in versions 8.0.6 and 7.0.17.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-hvvj-c8xx-9g35](https://github.com/OISF/suricata/security/advisories/GHSA-hvvj-c8xx-9g35) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/755d6c3061de4d7ba97f0ed31cdc17ab8cab4476](https://github.com/OISF/suricata/commit/755d6c3061de4d7ba97f0ed31cdc17ab8cab4476) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/7ec9d72d28b9370712cf77a5b9d40d6b5db27cb4](https://github.com/OISF/suricata/commit/7ec9d72d28b9370712cf77a5b9d40d6b5db27cb4) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/88adab8bd3d62912941647ab65032d5ec75c893a](https://github.com/OISF/suricata/commit/88adab8bd3d62912941647ab65032d5ec75c893a) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/9a54a043516e644bb7b9d34117a91977f950a281](https://github.com/OISF/suricata/commit/9a54a043516e644bb7b9d34117a91977f950a281) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/bc39274a638d1cca2391cfa4891c8b6c255ff9ce](https://github.com/OISF/suricata/commit/bc39274a638d1cca2391cfa4891c8b6c255ff9ce) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/c8f68b0e4f9e721dca1c9ed6e08597c6964c7ac3](https://github.com/OISF/suricata/commit/c8f68b0e4f9e721dca1c9ed6e08597c6964c7ac3) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-7.0.17](https://github.com/OISF/suricata/releases/tag/suricata-7.0.17) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8629](https://redmine.openinfosecfoundation.org/issues/8629) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-63452](https://nvd.nist.gov/vuln/detail/CVE-2026-63452)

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

**Suricata http1: repeated brotli compression bombs can cause excessive CPU consumption**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 8.0.0 until 8.0.6, the HTTP/1 parser limits decompression work per transaction but does not limit how many small brotli compression bombs a single flow can submit. With response-body-decompress-layer-limit enabled, repeated compressed responses make the decompression paths in rust/htp perform expensive work for every transaction, degrading packet processing and potentially causing loss of monitoring visibility or denial of service. This issue is fixed in version 8.0.6.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-j9cx-w9xm-5x84](https://github.com/OISF/suricata/security/advisories/GHSA-j9cx-w9xm-5x84) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/392b6aee2971a4b5e573850f5d832112509bcb5f](https://github.com/OISF/suricata/commit/392b6aee2971a4b5e573850f5d832112509bcb5f) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/e369bf29ee5bbd0cdf6a98dc4a3357ba43c86a88](https://github.com/OISF/suricata/commit/e369bf29ee5bbd0cdf6a98dc4a3357ba43c86a88) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8694](https://redmine.openinfosecfoundation.org/issues/8694) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-57222](https://nvd.nist.gov/vuln/detail/CVE-2026-57222)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Suricata ippair: hash collision can cause incorrect state reuse across IPv4 and IPv6**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to 7.0.17 and 8.0.6, crafted IPv4 and IPv6 address pairs can collide in the IPPair hash because src/ippair.c did not compare the IP address family before reusing IPPair-backed state. This can apply state from one IP family to another for xbits track ip_pair, FTP data expectations, and, on the 7.0 release line, thresholding, detection_filter, and rate_filter rules using track by_both, causing incorrect detection state. This issue is fixed in versions 8.0.6 and 7.0.17.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-2r8x-23fw-hgcg](https://github.com/OISF/suricata/security/advisories/GHSA-2r8x-23fw-hgcg) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/4a728464e6eb9e273bb02e3df0c28929b28db71d](https://github.com/OISF/suricata/commit/4a728464e6eb9e273bb02e3df0c28929b28db71d) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/9d788575c5d22a34eeed50d56557ed12b05e0aec](https://github.com/OISF/suricata/commit/9d788575c5d22a34eeed50d56557ed12b05e0aec) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/commit/c92e270c4a795c52bce610aa1ce9ebaf065c49e6](https://github.com/OISF/suricata/commit/c92e270c4a795c52bce610aa1ce9ebaf065c49e6) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-7.0.17](https://github.com/OISF/suricata/releases/tag/suricata-7.0.17) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-8.0.6](https://github.com/OISF/suricata/releases/tag/suricata-8.0.6) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8559](https://redmine.openinfosecfoundation.org/issues/8559) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-57228](https://nvd.nist.gov/vuln/detail/CVE-2026-57228)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Suricata smtp/mime: heap out-of-bounds read quoted-printable decoder**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. From 7.0.13 until 7.0.17, the SMTP MIME quoted-printable decoder in src/util-decode-mime.c can read one byte past a heap buffer when a quoted-printable escape sequence is split across traffic chunks and the following chunk contains exactly one byte. Crafted SMTP traffic can trigger the out-of-bounds read and crash Suricata when decode-quoted-printable MIME decoding is enabled. This issue is fixed in version 7.0.17.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-qxm4-q7vx-7xj4](https://github.com/OISF/suricata/security/advisories/GHSA-qxm4-q7vx-7xj4) (`x_refsource_CONFIRM`)
- [https://github.com/OISF/suricata/commit/19880f9d5bbe2b8f8e8867a577848dce2b532c86](https://github.com/OISF/suricata/commit/19880f9d5bbe2b8f8e8867a577848dce2b532c86) (`x_refsource_MISC`)
- [https://github.com/OISF/suricata/releases/tag/suricata-7.0.17](https://github.com/OISF/suricata/releases/tag/suricata-7.0.17) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8608](https://redmine.openinfosecfoundation.org/issues/8608) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
Doesn't affect 8.x
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564865
