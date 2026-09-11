From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suricata: security issues < 8.0.5
Date: Fri, 11 Sep 2026 06:21:40 +0000
Message-ID: <562162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562162
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2554)

## [CVE-2026-45759](https://nvd.nist.gov/vuln/detail/CVE-2026-45759)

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

**Suricata http1: quadratic Content-Disposition processing can lead to denial of service**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, Suricata could repeatedly perform expensive parsing of large HTTP `Content-Disposition` headers during HTTP response body processing. Crafted HTTP traffic could cause excessive CPU usage and denial of service. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, use a rule like `alert http1 any any -> any any (sid: 1; http.request_header; content: "Content-Disposition:"; startswith; bsize: > 8192; bypass;)`.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-cfq5-g2v5-6652](https://github.com/OISF/suricata/security/advisories/GHSA-cfq5-g2v5-6652) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8529](https://redmine.openinfosecfoundation.org/issues/8529) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45765](https://nvd.nist.gov/vuln/detail/CVE-2026-45765)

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

**Suricata dnp3: unbounded reassembly can lead to resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, DNP3 reassembly could buffer data without sufficient parser-level bounds. Crafted DNP3 traffic may cause Suricata to consume excessive memory, potentially resulting in denial of service. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, disable DNP3 (which is not enabled by default) if it is not needed, and/or define a limited `stream.reassembly.depth` (0 or absent is unlimited).

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-m8x4-c78g-r4vj](https://github.com/OISF/suricata/security/advisories/GHSA-m8x4-c78g-r4vj) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8460](https://redmine.openinfosecfoundation.org/issues/8460) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45761](https://nvd.nist.gov/vuln/detail/CVE-2026-45761)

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

**Suricata detect: case-insensitive frame handling can cause heap buffer overflow during rule load**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, a crafted rule using mixed-case frame syntax could trigger a heap buffer overflow while Suricata is loading signatures. The issue is reached during rule parsing/loading rather than by network traffic alone. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, preprocess rules to check that frames are all lowercase and/or only load trusted rulesets.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-r74x-74x5-r9vm](https://github.com/OISF/suricata/security/advisories/GHSA-r74x-74x5-r9vm) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8526](https://redmine.openinfosecfoundation.org/issues/8526) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45769](https://nvd.nist.gov/vuln/detail/CVE-2026-45769)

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

**ikev2: unbounded client transform storage can lead to resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5,IKEv2 parser state could grow without bounds while storing client transforms. Repeated crafted UDP traffic may cause Suricata to consume excessive memory, potentially resulting in denial of service. Versions 7.0.16 and 8.0.5 fix the issue. Some workarounds are available. Disable IKE application-layer parsing if it is not needed. Alternatively, use a rule to bypass ike flows after the first packets like `alert ike any any -> any any (sid: 2; flow.pkts_toserver: > 256; bypass; noalert;)`.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-hg2g-r464-5593](https://github.com/OISF/suricata/security/advisories/GHSA-hg2g-r464-5593) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8415](https://redmine.openinfosecfoundation.org/issues/8415) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45762](https://nvd.nist.gov/vuln/detail/CVE-2026-45762)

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

**Suricata defrag: missing address-family check can lead to remote crash**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, Suricata's IP defragmentation tracker lookup did not verify that an existing tracker used the same IP address family as the packet being processed. Under crafted fragmented IPv4/IPv6 traffic, an IPv6 fragment could be associated with an IPv4 defragmentation tracker. This can lead to a remote packet-triggered crash and denial of service when Suricata performs the relevant defragmentation. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, if using Suricata as an IDS with AF_PACKET, enabling AF_PACKET's `defrag` option may prevent Suricata from seeing such fragmented packets.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-gv2j-f6jv-3878](https://github.com/OISF/suricata/security/advisories/GHSA-gv2j-f6jv-3878) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8510](https://redmine.openinfosecfoundation.org/issues/8510) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45766](https://nvd.nist.gov/vuln/detail/CVE-2026-45766)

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

**Suricata nfs: unbounded stateful structures can lead to resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, certain NFS parser state structures were insufficiently bounded. Crafted NFS traffic may cause Suricata to consume excessive memory, potentially resulting in denial of service. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, disable NFS application-layer parsing if it is not needed.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-jqr4-ch38-wvm6](https://github.com/OISF/suricata/security/advisories/GHSA-jqr4-ch38-wvm6) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8418](https://redmine.openinfosecfoundation.org/issues/8418) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45767](https://nvd.nist.gov/vuln/detail/CVE-2026-45767)

**4.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Suricata datasets: save to absolute filename can be bypassed when combined with load command**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, a malicious rule could potentially overwrite any file on the file system on rule load or reload. Versions 7.0.16 and 8.0.5 fix the issue. Some workarounds are available. Preprocess `load`+ `save` rules to disallow absolute filenames for save, use Suricata's privilege dropping to limit writable files, and/or configure landlock in suricata.yaml.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-gfxq-gffp-w9rv](https://github.com/OISF/suricata/security/advisories/GHSA-gfxq-gffp-w9rv) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8546](https://redmine.openinfosecfoundation.org/issues/8546) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45752](https://nvd.nist.gov/vuln/detail/CVE-2026-45752)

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

**Suricata detect/transform: use-after-free in decompress transforms**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Starting in version 8.0.0 and prior to version 8.0.5, when certain detection transforms are chained, the decompress transform pipeline could read from an inspection buffer after it had been reallocated and freed. The issue is reached during network traffic processing, but requires a malicious rule as Suricata will crash whatever the traffic. Version 8.0.5 contains a fix. As a workaround, avoid rules that chain `gunzip` or `zlib_deflate` with `max-size` bigger than 4096 after another transform.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-qmc9-vqq2-8mv3](https://github.com/OISF/suricata/security/advisories/GHSA-qmc9-vqq2-8mv3) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8536](https://redmine.openinfosecfoundation.org/issues/8536) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45763](https://nvd.nist.gov/vuln/detail/CVE-2026-45763)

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

**Suricata lua: sandbox allocation limit not enforced for new allocations**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Starting in version 8.0.0 and prior to version 8.0.5, when Lua rule execution is enabled, the Lua sandbox memory limit was not consistently enforced for new allocations. Certain Lua allocation patterns could exceed `security.lua.max-bytes` without triggering the intended memory limit, making the configured sandbox limit unreliable. This requires Lua rules to be enabled and an affected Lua script/rule to be loaded. Version 8.0.5 contains a fix. As a workaround, disable `security.lua.allow-rules` unless Lua rules are required.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-9h43-frr8-xx6m](https://github.com/OISF/suricata/security/advisories/GHSA-9h43-frr8-xx6m) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8507](https://redmine.openinfosecfoundation.org/issues/8507) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-46387](https://nvd.nist.gov/vuln/detail/CVE-2026-46387)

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

**Suricata http2: decompression bomb can cause denial of service in Suricata**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, Suricata's HTTP/2 decompression path could grow the decompressed response-body buffer without an effective upper bound. A crafted HTTP/2 DATA payload using a high compression ratio, such as gzip, deflate, or brotli compressed data, could cause Suricata to allocate excessive memory while decompressing the payload. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, disable HTTP2.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-45p7-j5wm-8wrx](https://github.com/OISF/suricata/security/advisories/GHSA-45p7-j5wm-8wrx) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8513](https://redmine.openinfosecfoundation.org/issues/8513) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45751](https://nvd.nist.gov/vuln/detail/CVE-2026-45751)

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

**Suricata detect/transform: use-after-free in dotprefix transform**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, Suricata's inspection-buffer helper could leave an inspection pointer referencing freed memory after a chained transform caused the backing buffer to be reallocated. The issue is reached during a specific network traffic processing, and requires a specific but not malicious rule. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, avoid rules that chain `dotprefix` transform after another one.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-59q6-j4w8-8pjx](https://github.com/OISF/suricata/security/advisories/GHSA-59q6-j4w8-8pjx) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8537](https://redmine.openinfosecfoundation.org/issues/8537) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45770](https://nvd.nist.gov/vuln/detail/CVE-2026-45770)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Suricata lua: excessive flow variable registration can bypass sandbox**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Starting in version 8.0.0 and prior to version 8.0.5, a Lua rule that registers too many flow variables can corrupt Lua detection state and may bypass Suricata's restricted Lua sandbox. This requires an affected Lua script/rule to be loaded. Excessive flow variables being registered may also cause Suricata to crash. Version 8.0.5 contains a fix. As a workaround, disable `security.lua.allow-rules` unless Lua rules are required.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-653j-cc95-vj4c](https://github.com/OISF/suricata/security/advisories/GHSA-653j-cc95-vj4c) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8556](https://redmine.openinfosecfoundation.org/issues/8556) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45764](https://nvd.nist.gov/vuln/detail/CVE-2026-45764)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Suricata http2: protocol-change type confusion can lead to denial of service**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Prior to versions 7.0.16 and 8.0.5, a protocol change while processing HTTP/2 traffic could lead to type confusion in Suricata. Crafted traffic may cause Suricata to crash, resulting in denial of service. Versions 7.0.16 and 8.0.5 contain a fix. As a workaround, disable HTTP/2 parsing if it is not required.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-5rvq-72r5-rqhr](https://github.com/OISF/suricata/security/advisories/GHSA-5rvq-72r5-rqhr) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8492](https://redmine.openinfosecfoundation.org/issues/8492) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

## [CVE-2026-45768](https://nvd.nist.gov/vuln/detail/CVE-2026-45768)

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

**Suricata ldap: unbounded responses per transaction can lead to resource exhaustion**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Starting in version 8.0.0 and prior to version 8.0.5, LDAP transaction state could store an unbounded number of responses. Because LDAP can be processed over UDP, crafted traffic may cause Suricata to consume excessive memory, potentially resulting in denial of service. Version 8.0.5 contains a fix. As a workaround, disable LDAP application-layer parsing where it is not required. Alternatively, use a rule like `alert ldap any any -> any any (sid: 1; ldap.responses.count: >1024; bypass;)`.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-cr4x-w4c4-57p7](https://github.com/OISF/suricata/security/advisories/GHSA-cr4x-w4c4-57p7) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8405](https://redmine.openinfosecfoundation.org/issues/8405) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562162
