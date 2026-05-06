From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: XSS via MCP OAuth client
Date: Wed, 06 May 2026 07:49:58 +0000
Message-ID: <517185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517185
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42235](https://nvd.nist.gov/vuln/detail/CVE-2026-42235)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1396)
- affected package maintainers: cc @wrbbz, @sweenu, @AdrienLemaire, @gepbird

## Description

n8n is an open source workflow automation platform. Prior to versions 1.123.32, 2.17.4, and 2.18.1, an unauthenticated attacker could register a malicious MCP OAuth client with a crafted client_name. If a victim user authorized the OAuth consent dialog and a second user subsequently revoked that access, a toast notification would render the injected script. Clicking the link would execute arbitrary JavaScript in the victim's authenticated n8n browser session, enabling credential and session token theft, workflow manipulation, or privilege escalation. This issue has been patched in versions 1.123.32, 2.17.4, and 2.18.1.

## References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-537j-gqpc-p7fq](https://github.com/n8n-io/n8n/security/advisories/GHSA-537j-gqpc-p7fq) (`x_refsource_CONFIRM`)

Affected packages
- `n8n` (1.123.27@nixos-25.11, 2.15.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517185
