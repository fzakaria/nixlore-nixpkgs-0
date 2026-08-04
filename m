From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Litestar: AllowedHostsMiddleware bypasses host validation via client-controlled X-Forwarded-Host header
Date: Tue, 04 Aug 2026 11:10:38 +0000
Message-ID: <549106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549106
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2345)

## [CVE-2026-48061](https://nvd.nist.gov/vuln/detail/CVE-2026-48061)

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

**Litestar: AllowedHostsMiddleware bypasses host validation via client-controlled X-Forwarded-Host header**
Litestar is an Asynchronous Server Gateway Interface (ASGI) framework. In versions prior to 2.22.0, an attacker can bypass the allowed hosts validation by omitting the Host header and supplying an X-Forwarded-Host header set to a whitelisted domain. The AllowedHostsMiddleware trusts the X-Forwarded-Host header as a fallback when the Host header is absent. Since X-Forwarded-Host is a client-controllable header, this enables host header injection attacks such as password reset poisoning, cache poisoning, and server-side request routing manipulation. Any application using AllowedHostsConfig is affected when deployed without a reverse proxy that strips X-Forwarded-Host, or when accepting HTTP/1.0 connections. This issue has been fixed in version 2.22.0.

### References

- [https://github.com/litestar-org/litestar/security/advisories/GHSA-3qmc-cj7q-62hv](https://github.com/litestar-org/litestar/security/advisories/GHSA-3qmc-cj7q-62hv) (`x_refsource_CONFIRM`)
- [https://github.com/litestar-org/litestar/commit/6930a20ceb543912cd651b42deae5b9f3637a262](https://github.com/litestar-org/litestar/commit/6930a20ceb543912cd651b42deae5b9f3637a262) (`x_refsource_MISC`)

### Affected packages

- `litestar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+litestar+in%3Atitle+-%3E+in%3Atitle))
  - 2.21.1@nixos-26.05
  - 2.21.1@nixos-unstable
- `python313Packages.litestar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.litestar+in%3Atitle+-%3E+in%3Atitle))
  - 2.21.1@nixos-26.05
  - 2.21.1@nixos-unstable
- `python314Packages.litestar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.litestar+in%3Atitle+-%3E+in%3Atitle))
  - 2.21.1@nixos-26.05
  - 2.21.1@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549106
