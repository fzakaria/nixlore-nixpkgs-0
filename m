From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeSWITCH: security issues below 1.11.1
Date: Wed, 10 Jun 2026 12:08:28 +0000
Message-ID: <530329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530329
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1898)

## [CVE-2026-49848](https://nvd.nist.gov/vuln/detail/CVE-2026-49848)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**FreeSWITCH: Pre-authentication `userVariables` injection in `mod_verto`**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.1, mod_verto's check_auth userauth branch wrote request-supplied userVariables into the connection state before comparing the supplied password. The writes are append-only and the connection is not closed on a failed compare, so values declared on bad-password attempts persisted on the same WebSocket and carried into a subsequent successful login on that connection. This issue has been patched in version 1.11.1.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-j38x-xm7f-9p2f](https://github.com/signalwire/freeswitch/security/advisories/GHSA-j38x-xm7f-9p2f) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.1](https://github.com/signalwire/freeswitch/releases/tag/v1.11.1) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49475](https://nvd.nist.gov/vuln/detail/CVE-2026-49475)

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

**FreeSWITCH: Out-of-bounds memory access in core STUN attribute parsing**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.0, a STUN packet whose declared attribute length is shorter than the structure the parser casts to causes the parser to read and write past the end of the attribute, producing an out-of-bounds memory access on the per-leg media buffer. This issue has been patched in version 1.11.0.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-9j6h-hc95-q926](https://github.com/signalwire/freeswitch/security/advisories/GHSA-9j6h-hc95-q926) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.0](https://github.com/signalwire/freeswitch/releases/tag/v1.11.0) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49840](https://nvd.nist.gov/vuln/detail/CVE-2026-49840)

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

**FreeSWITCH: Pre-authentication heap buffer overflow in libesl `Content-Length` parsing**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.1, esl_recv_event() parses Content-Length with atol() and passes the result straight to malloc(len + 1) with no sign or magnitude check. A malicious or man-in-the-middle ESL peer can send a frame with a negative Content-Length to corrupt the heap of, or crash, any process linked against libesl, before the client has authenticated to that peer. This issue has been patched in version 1.11.1.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-g597-9fgg-ghg9](https://github.com/signalwire/freeswitch/security/advisories/GHSA-g597-9fgg-ghg9) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.1](https://github.com/signalwire/freeswitch/releases/tag/v1.11.1) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49842](https://nvd.nist.gov/vuln/detail/CVE-2026-49842)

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

**FreeSWITCH: Pre-authentication bandwidth amplification via `mod_verto` speed-test frames**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.1, mod_verto's WebSocket frame loop intercepts a #-prefixed speed-test protocol (#SPU / #SPB / #SPE) before any authentication check. The declared payload size in #SPU was parsed with atoi() and only rejected non-positive values, so an unauthenticated peer could request up to INT_MAX bytes. The server then wrote roughly size * 10 bytes back during the download phase, on the order of 20 GB per request, yielding strong outbound bandwidth amplification from a short request. This issue has been patched in version 1.11.1.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-p3gx-p2w7-wp35](https://github.com/signalwire/freeswitch/security/advisories/GHSA-p3gx-p2w7-wp35) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.1](https://github.com/signalwire/freeswitch/releases/tag/v1.11.1) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49847](https://nvd.nist.gov/vuln/detail/CVE-2026-49847)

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

**FreeSWITCH: Stack overflow in bundled cJSON parser via deeply nested JSON**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.1, a single unauthenticated WebSocket frame containing a deeply nested JSON document crashes the FreeSWITCH process via stack overflow, terminating all calls and sessions on the host. The recursion drives the worker thread's stack pointer into the stack guard page, raising SIGSEGV from the kernel before any usable write primitive develops. This issue has been patched in version 1.11.1.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-2v74-pcgh-75wg](https://github.com/signalwire/freeswitch/security/advisories/GHSA-2v74-pcgh-75wg) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.1](https://github.com/signalwire/freeswitch/releases/tag/v1.11.1) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49472](https://nvd.nist.gov/vuln/detail/CVE-2026-49472)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**FreeSWITCH includes a vulnerable function, PREFIX(prologTok)() from libexpat**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.0, FreeSWITCH includes a vulnerable function, PREFIX(prologTok)(), in libs/xmlrpc-c/lib/expat/xmltok/xmltok_impl.c, which was cloned from an outdated and vulnerable version in libexpat/libexpat. The function did not receive the corresponding security patch. This issue has been patched in version 1.11.0.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-4jm3-xpcm-mwwq](https://github.com/signalwire/freeswitch/security/advisories/GHSA-4jm3-xpcm-mwwq) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.0](https://github.com/signalwire/freeswitch/releases/tag/v1.11.0) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49841](https://nvd.nist.gov/vuln/detail/CVE-2026-49841)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**FreeSWITCH: Pre-authentication heap buffer overflow in `mod_verto` HTTP POST body read**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.1, the mod_verto HTTP request handler allocates a fixed 2 MiB buffer for a POST application/x-www-form-urlencoded body but accepts Content-Length up to just under 10 MiB. The body-read loop is bounded by Content-Length rather than the buffer size, producing an attacker-controlled heap overflow of up to ~8 MiB -- before the HTTP basic-auth check runs. This issue has been patched in version 1.11.1.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-wfrq-qvg2-f88f](https://github.com/signalwire/freeswitch/security/advisories/GHSA-wfrq-qvg2-f88f) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.1](https://github.com/signalwire/freeswitch/releases/tag/v1.11.1) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

## [CVE-2026-49843](https://nvd.nist.gov/vuln/detail/CVE-2026-49843)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**FreeSWITCH: Pre-authentication session eviction via attacker-chosen `sessid` in `mod_verto`**
FreeSWITCH is a Software Defined Telecom Stack enabling the digital transformation from proprietary telecom switches to a software implementation that runs on any commodity hardware. Prior to version 1.11.1, mod_verto's JSON-RPC handler bound the connection to the client-supplied sessid on the first frame, before the authentication gate. Binding inserts the connection into the global session hash and, on a key collision, drops the prior occupant of that slot — sending it a verto.punt, detaching its calls, and closing its socket. An unauthenticated network attacker who knows a target session UUID could therefore evict the legitimate client. This issue has been patched in version 1.11.1.

### References

- [https://github.com/signalwire/freeswitch/security/advisories/GHSA-9457-fxr9-x78m](https://github.com/signalwire/freeswitch/security/advisories/GHSA-9457-fxr9-x78m) (`x_refsource_CONFIRM`)
- [https://github.com/signalwire/freeswitch/releases/tag/v1.11.1](https://github.com/signalwire/freeswitch/releases/tag/v1.11.1) (`x_refsource_MISC`)

### Affected packages

- `freeswitch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeswitch+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.12@nixos-26.05
  - 1.10.12@nixos-unstable
Affected package maintainers: cc @MikaelFangel

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530329
