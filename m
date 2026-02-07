From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tcpflow has TIM Element OOB Write in wifipcap
Date: Sat, 07 Feb 2026 23:29:05 +0000
Message-ID: <488127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488127
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25061](https://nvd.nist.gov/vuln/detail/CVE-2026-25061)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0172)
- affected package maintainers: cc @obadz, @7c6f434c

## Description

tcpflow is a TCP/IP packet demultiplexer. In versions up to and including 1.61, wifipcap parses 802.11 management frame elements and performs a length check on the wrong field when handling the TIM element. A crafted frame with a large TIM length can cause a 1-byte out-of-bounds write past `tim.bitmap[251]`. The overflow is small and DoS is the likely impact; code execution is potential, but still up in the air. The affected structure is stack-allocated in `handle_beacon()` and related handlers. As of time of publication, no known patches are available.

Affected packages
- `tcpflow` (1.6.1@nixos-25.05, 1.6.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/simsong/tcpflow/security/advisories/GHSA-q5q6-frrv-9rj6
Upstream patch: https://github.com/simsong/tcpflow/commit/1d84fe8d59bb52c9a9da446a0fe6a31b2de15612
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488127
