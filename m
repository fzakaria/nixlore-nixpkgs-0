From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: Unauthenticated Denial of Service via MCP Client Registration
Date: Wed, 06 May 2026 07:48:40 +0000
Message-ID: <517174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517174
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42236](https://nvd.nist.gov/vuln/detail/CVE-2026-42236)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1385)
- affected package maintainers: cc @wrbbz, @sweenu, @AdrienLemaire, @gepbird

## Description

n8n is an open source workflow automation platform. Prior to versions 1.123.32, 2.17.4, and 2.18.1, the MCP OAuth client registration endpoint accepted unauthenticated requests and stored client data without adequate resource controls. An unauthenticated remote attacker could exhaust server memory resources by sending large registration payloads, rendering the n8n instance unavailable. The MCP enable/disable toggle gates MCP access but did not restrict client registrations, meaning the endpoint is reachable regardless of whether MCP access is enabled on the instance. This issue has been patched in versions 1.123.32, 2.17.4, and 2.18.1.

## References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-49m9-pgww-9vq6](https://github.com/n8n-io/n8n/security/advisories/GHSA-49m9-pgww-9vq6) (`x_refsource_CONFIRM`)

Affected packages
- `n8n` (1.123.27@nixos-25.11, 2.15.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517174
