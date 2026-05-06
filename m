From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: Public API Variables IDOR Allows Cross-Project Secret Disclosure
Date: Wed, 06 May 2026 07:50:12 +0000
Message-ID: <517190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517190
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42227](https://nvd.nist.gov/vuln/detail/CVE-2026-42227)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1401)
- affected package maintainers: cc @wrbbz, @sweenu, @AdrienLemaire, @gepbird

## Description

n8n is an open source workflow automation platform. Prior to versions 1.123.32, 2.17.4, and 2.18.1, an authenticated user with a valid API key scoped to variable:list could read variables from projects they are not a member of by supplying an arbitrary projectId query parameter to the public API variables endpoint. The handler queried the variables repository directly without enforcing project membership checks, bypassing the authorization-aware service layer used by the internal enterprise controller. If variables were misused to store sensitive information such as credentials or tokens, they should be rotated immediately. This issue only affects licensed enterprise or team deployments with multiple projects and the variables feature enabled. This issue has been patched in versions 1.123.32, 2.17.4, and 2.18.1.

## References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-756q-gq9h-fp22](https://github.com/n8n-io/n8n/security/advisories/GHSA-756q-gq9h-fp22) (`x_refsource_CONFIRM`)

Affected packages
- `n8n` (1.123.27@nixos-25.11, 2.15.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517190
