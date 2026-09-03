From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.httpx2: security issues < 2.12.0
Date: Thu, 03 Sep 2026 10:50:47 +0000
Message-ID: <559489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559489
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2483)

## [CVE-2026-84380](https://nvd.nist.gov/vuln/detail/CVE-2026-84380)

**5.6 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**HTTPX2: Conflicting Content-Length and Transfer-Encoding headers can be auto-generated**
HTTPX2 is a next generation HTTP client for Python. Prior to 2.11.0, Request._prepare() in src/httpx2/httpx2/_models.py can add a body-derived Content-Length header to a request that already contains a caller-supplied Transfer-Encoding header because its setdefault() processing checks each default header independently rather than treating the two framing headers as mutually exclusive. Fixed-size byte, JSON, form, and known-length multipart bodies can therefore be serialized over HTTP/1.1 with both headers, allowing request smuggling or connection desynchronization when downstream intermediaries disagree about which framing header takes precedence. This issue is fixed in version 2.11.0.

### References

- [https://github.com/pydantic/httpx2/security/advisories/GHSA-pf96-p4fj-6566](https://github.com/pydantic/httpx2/security/advisories/GHSA-pf96-p4fj-6566) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/httpx2/pull/1137](https://github.com/pydantic/httpx2/pull/1137) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/commit/829b93a2393212996f613e635261f777d9ec6eab](https://github.com/pydantic/httpx2/commit/829b93a2393212996f613e635261f777d9ec6eab) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/releases/tag/v2.11.0](https://github.com/pydantic/httpx2/releases/tag/v2.11.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
- `python314Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
Affected package maintainers: cc @mweinelt

## [CVE-2026-84378](https://nvd.nist.gov/vuln/detail/CVE-2026-84378)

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

**HTTPX2: Quadratic SSE line buffering can cause CPU denial of service**
HTTPX2 is a next generation HTTP client for Python. From 2.5.0 until 2.10.0, the HTTPX2 Server-Sent Events parser in src/httpx2/httpx2/_sse.py repeatedly copies and rescans buffered text in _SSELineDecoder.decode() when an attacker-controlled or compromised SSE endpoint splits one unterminated line across many response chunks. The behavior affects httpx2.Client.sse() and httpx2.AsyncClient.sse(), and the total processing work grows quadratically with the line length, allowing a crafted stream to consume excessive CPU and block a synchronous worker or asynchronous event loop. This issue is fixed in version 2.10.0.

### References

- [https://github.com/pydantic/httpx2/security/advisories/GHSA-f2fp-rgf2-35cp](https://github.com/pydantic/httpx2/security/advisories/GHSA-f2fp-rgf2-35cp) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/httpx2/pull/1071](https://github.com/pydantic/httpx2/pull/1071) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/pull/1117](https://github.com/pydantic/httpx2/pull/1117) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/commit/cbfc0e04ef6507da29ccbb3b9c2e5b23dd693414](https://github.com/pydantic/httpx2/commit/cbfc0e04ef6507da29ccbb3b9c2e5b23dd693414) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/releases/tag/v2.10.0](https://github.com/pydantic/httpx2/releases/tag/v2.10.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
- `python314Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
Affected package maintainers: cc @mweinelt

## [CVE-2026-84382](https://nvd.nist.gov/vuln/detail/CVE-2026-84382)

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

**HTTPX2: Streaming response decompression does not bound peak memory (decompression amplification)**
HTTPX2 is a next generation HTTP client for Python. Prior to 2.12.0, the HTTPX2 content decoders in src/httpx2/httpx2/_decoders.py fully inflate each gzip, deflate, br, or zstd network chunk before iter_bytes() or aiter_bytes() yields bounded pieces to the application. A 64 KiB compressed chunk can expand to approximately 64 MiB in one intermediate allocation, so an attacker-controlled or compromised server can cause severe memory pressure or out-of-memory process termination even when the application streams the response. This issue is fixed in version 2.12.0.

### References

- [https://github.com/pydantic/httpx2/security/advisories/GHSA-8xx6-hgc6-gc2m](https://github.com/pydantic/httpx2/security/advisories/GHSA-8xx6-hgc6-gc2m) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/httpx2/pull/1126](https://github.com/pydantic/httpx2/pull/1126) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/commit/4fd0c70a3f207c618b145934792f791bccfb39f8](https://github.com/pydantic/httpx2/commit/4fd0c70a3f207c618b145934792f791bccfb39f8) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/releases/tag/v2.12.0](https://github.com/pydantic/httpx2/releases/tag/v2.12.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
- `python314Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
Affected package maintainers: cc @mweinelt

## [CVE-2026-84381](https://nvd.nist.gov/vuln/detail/CVE-2026-84381)

**8.1 HIGH** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**HTTPX2: Secure WebSocket traffic sent without TLS through SOCKS proxies**
HTTPX2 is a next generation HTTP client for Python. Prior to 2.10.0, httpcore2 fails to start TLS in src/httpcore2/httpcore2/_sync/socks_proxy.py and src/httpcore2/httpcore2/_async/socks_proxy.py when the remote origin uses wss through a SOCKS5 proxy because the TLS upgrade condition only recognizes https. HTTPX2 exposes the flaw through Client.websocket() and AsyncClient.websocket() from 2.6.0 through 2.9.1, so the opening handshake, query parameters, Authorization headers, cookies, and subsequent frames can cross the proxy path in plaintext without certificate verification. An attacker controlling or observing that path can read or modify traffic and impersonate the WebSocket server. This issue is fixed in httpcore2 2.10.0 and HTTPX2 2.10.0.

### References

- [https://github.com/pydantic/httpx2/security/advisories/GHSA-7mj9-2mp8-4m2p](https://github.com/pydantic/httpx2/security/advisories/GHSA-7mj9-2mp8-4m2p) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/httpx2/pull/1104](https://github.com/pydantic/httpx2/pull/1104) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/commit/fb008dd700b761d955210d9692475c3e2f379453](https://github.com/pydantic/httpx2/commit/fb008dd700b761d955210d9692475c3e2f379453) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/releases/tag/v2.10.0](https://github.com/pydantic/httpx2/releases/tag/v2.10.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
- `python314Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
Affected package maintainers: cc @mweinelt

## [CVE-2026-84379](https://nvd.nist.gov/vuln/detail/CVE-2026-84379)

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

**HTTPX2: Multipart part header injection via unvalidated file Content-Type and custom headers**
HTTPX2 is a next generation HTTP client for Python. Prior to 2.11.0, FileField.render_headers() in src/httpx2/httpx2/_multipart.py directly interpolates attacker-controlled content_type values and custom headers from the files= three-element (filename, content, content_type) tuple and the files= four-element (filename, content, content_type, headers) tuple into multipart/form-data part headers without validating header names or values. CR or LF characters can terminate a part header, inject additional part headers, or end the part header block early, allowing a downstream multipart parser to treat attacker-supplied lines as genuine headers and potentially alter part semantics or bypass header-based checks. This issue is fixed in version 2.11.0.

### References

- [https://github.com/pydantic/httpx2/security/advisories/GHSA-h4x7-gw46-3wm6](https://github.com/pydantic/httpx2/security/advisories/GHSA-h4x7-gw46-3wm6) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/pydantic/httpx2/pull/1142](https://github.com/pydantic/httpx2/pull/1142) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/commit/de96d810ee4e309d118982fe7084a46a2bcd600d](https://github.com/pydantic/httpx2/commit/de96d810ee4e309d118982fe7084a46a2bcd600d) (`x_refsource_MISC`)
- [https://github.com/pydantic/httpx2/releases/tag/v2.11.0](https://github.com/pydantic/httpx2/releases/tag/v2.11.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
- `python314Packages.httpx2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.httpx2+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@nixos-unstable
Affected package maintainers: cc @mweinelt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559489
