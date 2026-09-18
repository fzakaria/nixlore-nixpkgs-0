From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.sanic: security issues < 24.12.1 (backport needed)
Date: Fri, 18 Sep 2026 09:02:44 +0000
Message-ID: <564493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564493
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2631)

## [CVE-2026-85077](https://nvd.nist.gov/vuln/detail/CVE-2026-85077)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Sanic: HTTP response header injection via missing CR/LF validation in Sanic HTTP/1.1 responses**
Sanic is an opensource python web server/framework. Prior to version 24.12.1, and in version 25.12.0, the HTTP/1.1 response pipeline in sanic/response/types.py serializes response header names and values without rejecting carriage-return or line-feed characters. Applications that place attacker-controlled data in response.headers, file(..., filename=...), or cookie path and domain attributes can therefore emit injected headers and may split responses. Depending on application and proxy behavior, this can enable session fixation through injected cookies, cache poisoning, or security-header corruption. This issue is fixed in versions 24.12.1 and 25.12.1.

### References

- [https://github.com/sanic-org/sanic/security/advisories/GHSA-m64h-22vf-48wm](https://github.com/sanic-org/sanic/security/advisories/GHSA-m64h-22vf-48wm) (`x_refsource_CONFIRM`)
- [https://github.com/sanic-org/sanic/pull/3164](https://github.com/sanic-org/sanic/pull/3164) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/pull/3165](https://github.com/sanic-org/sanic/pull/3165) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/commit/47349d689d65fa1907977ac100e867894aeafb22](https://github.com/sanic-org/sanic/commit/47349d689d65fa1907977ac100e867894aeafb22) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/commit/9a95bb1c187558949606b915f5162c15f2db781b](https://github.com/sanic-org/sanic/commit/9a95bb1c187558949606b915f5162c15f2db781b) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/commit/a332796506c7c588b6930b02a8886e43eb8ea8d6](https://github.com/sanic-org/sanic/commit/a332796506c7c588b6930b02a8886e43eb8ea8d6) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/releases/tag/v24.12.1](https://github.com/sanic-org/sanic/releases/tag/v24.12.1) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/releases/tag/v25.12.1](https://github.com/sanic-org/sanic/releases/tag/v25.12.1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.sanic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.sanic+in%3Atitle+-%3E+in%3Atitle))
  - 25.12.0@nixos-26.05
  - 25.12.0@nixos-unstable
- `python314Packages.sanic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.sanic+in%3Atitle+-%3E+in%3Atitle))
  - 25.12.0@nixos-26.05
  - 25.12.0@nixos-unstable
Affected package maintainers: cc @p0lyw0lf

## [CVE-2026-85078](https://nvd.nist.gov/vuln/detail/CVE-2026-85078)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**sanic chunked trailer request smuggling allows hidden second request execution**
Sanic is an opensource python web server/framework. In version 25.12.0, Sanic's core HTTP/1.1 chunked-body handling does not fully consume the trailer-part after the terminating zero chunk before reusing the keep-alive connection buffer. A remote unauthenticated client can place attacker-controlled bytes in that trailer region, causing Sanic to parse and route them as a hidden second request after the outer request. This breaks HTTP request-boundary integrity and can provide a request-smuggling primitive when Sanic is deployed behind intermediaries. This issue is fixed in version 25.12.1.

### References

- [https://github.com/sanic-org/sanic/security/advisories/GHSA-wmj6-g64g-j7q5](https://github.com/sanic-org/sanic/security/advisories/GHSA-wmj6-g64g-j7q5) (`x_refsource_CONFIRM`)
- [https://github.com/sanic-org/sanic/pull/3164](https://github.com/sanic-org/sanic/pull/3164) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/pull/3165](https://github.com/sanic-org/sanic/pull/3165) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/commit/47349d689d65fa1907977ac100e867894aeafb22](https://github.com/sanic-org/sanic/commit/47349d689d65fa1907977ac100e867894aeafb22) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/commit/69a10d3b06babaa9e5f6d1af577364e9e53b6dea](https://github.com/sanic-org/sanic/commit/69a10d3b06babaa9e5f6d1af577364e9e53b6dea) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/commit/a332796506c7c588b6930b02a8886e43eb8ea8d6](https://github.com/sanic-org/sanic/commit/a332796506c7c588b6930b02a8886e43eb8ea8d6) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/releases/tag/v24.12.1](https://github.com/sanic-org/sanic/releases/tag/v24.12.1) (`x_refsource_MISC`)
- [https://github.com/sanic-org/sanic/releases/tag/v25.12.1](https://github.com/sanic-org/sanic/releases/tag/v25.12.1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.sanic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.sanic+in%3Atitle+-%3E+in%3Atitle))
  - 25.12.0@nixos-26.05
  - 25.12.0@nixos-unstable
- `python314Packages.sanic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.sanic+in%3Atitle+-%3E+in%3Atitle))
  - 25.12.0@nixos-26.05
  - 25.12.0@nixos-unstable
Affected package maintainers: cc @p0lyw0lf

### Additional comment
```
Needs a backport to stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564493
