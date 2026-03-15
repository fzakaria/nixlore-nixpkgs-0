From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Integer_Underflow_in_Lexbor_ISO=E2=80=912022=E2=80=91JP_Encoder?=
Date: Sun, 15 Mar 2026 16:39:44 +0000
Message-ID: <500121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500121
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29078](https://nvd.nist.gov/vuln/detail/CVE-2026-29078)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0633)

## Description

Lexbor is a web browser engine library. Prior to 2.7.0, the ISO‑2022‑JP encoder in Lexbor fails to reset the temporary size variable between iterations. The statement ctx->buffer_used -= size with a stale size = 3 causes an integer underflow that wraps to SIZE_MAX. Afterwards, memcpy is called with a negative length, leading to an out‑of‑bounds read from the stack and an out‑of‑bounds write to the heap. The source data is partially controllable via the contents of the DOM tree. This vulnerability is fixed in 2.7.0.

Affected packages
- `lexbor` (2.6.0-unstable-2025-11-24@nixos-25.11, 2.6.0-unstable-2025-11-24@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/lexbor/lexbor/security/advisories/GHSA-mrwr-xh7f-96v3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500121
