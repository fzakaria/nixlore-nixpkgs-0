From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cap'n Proto: Integer overflow in KJ-HTTP chunk size
Date: Fri, 13 Mar 2026 17:51:57 +0000
Message-ID: <499625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499625
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32240](https://nvd.nist.gov/vuln/detail/CVE-2026-32240)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0626)
- affected package maintainers: cc @lf-, @9999years, @RaitoBezarius, @Qyriad, @alois31

## Description

Cap'n Proto is a data interchange format and capability-based RPC system. Prior to 1.4.0, when using Transfer-Encoding: chunked, if a chunk's size parsed to a value of 2^64 or larger, it would be truncated to a 64-bit integer. In theory, this bug could enable HTTP request/response smuggling. This vulnerability is fixed in 1.4.0.

Affected packages
- `capnproto` (1.2.0@nixos-25.11, 1.2.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/capnproto/capnproto/security/advisories/GHSA-vpcq-mx5v-32wm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499625
