From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenBao has Reflected XSS in its OIDC authentication error message
Date: Tue, 31 Mar 2026 11:51:32 +0000
Message-ID: <505284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505284
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33758](https://nvd.nist.gov/vuln/detail/CVE-2026-33758)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0843)
- affected package maintainers: cc @emilylange, @brianmay

## Description

OpenBao is an open source identity-based secrets management system. Prior to version 2.5.2, OpenBao installations that have an OIDC/JWT authentication method enabled and a role with `callback_mode=direct` configured are vulnerable to XSS via the  `error_description` parameter on the page for a failed authentication. This allows an attacker access to the token used in the Web UI by a victim. The `error_description` parameter has been replaced with a static error message in v2.5.2. The vulnerability can be mitigated by removing any roles with `callback_mode` set to `direct`.

Affected packages
- `openbao` (2.4.4@nixos-25.11, 2.5.1@nixos-unstable)

## Additional comment
```
https://github.com/openbao/openbao/security/advisories/GHSA-cpj3-3r2f-xj59
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505284
