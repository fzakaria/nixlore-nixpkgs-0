From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenBao's Certificate Authentication Allows Token Renewal With Different Certificate
Date: Wed, 22 Apr 2026 14:51:38 +0000
Message-ID: <512418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512418
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39388](https://nvd.nist.gov/vuln/detail/CVE-2026-39388)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1215)
- affected package maintainers: cc @emilylange, @brianmay

## Description

OpenBao is an open source identity-based secrets management system. Prior to version 2.5.3, OpenBao's Certificate authentication method, when a token renewal is requested and `disable_binding=true` is set, attempts to verify the current request's presented mTLS certificate matches the original. Token renewals for other authentication methods do not require any supplied login information. Due to incorrect matching, the certificate authentication method would allow renewal of tokens for which the attacker had a sibling certificate+key signed by the same CA, but which did not necessarily match the original role or the originally supplied certificate. This implies an attacker could still authenticate to OpenBao in a similar scope, however, token renewal implies that an attacker may be able to extend the lifetime of dynamic leases held by the original token. This attack requires knowledge of either the original token or its accessor. This vulnerability is original from HashiCorp Vault. This is addressed in v2.5.3. As a workaround, ensure privileged roles are tightly scoped to single certificates.

## References

- [https://github.com/openbao/openbao/security/advisories/GHSA-7ccv-rp6m-rffr](https://github.com/openbao/openbao/security/advisories/GHSA-7ccv-rp6m-rffr) (`x_refsource_CONFIRM`)

Affected packages
- `openbao` (2.5.2@nixos-25.11, 2.5.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512418
