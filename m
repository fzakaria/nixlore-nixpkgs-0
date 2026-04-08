From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rack::Session::Cookie secrets: decrypt failure fallback enables secretless session forgery and Marshal deserialization
Date: Wed, 08 Apr 2026 12:22:18 +0000
Message-ID: <507921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507921
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39324](https://nvd.nist.gov/vuln/detail/CVE-2026-39324)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1000)

## Description

Rack::Session is a session management implementation for Rack. From 2.0.0 to before 2.1.2, Rack::Session::Cookie incorrectly handles decryption failures when configured with secrets:. If cookie decryption fails, the implementation falls back to a default decoder instead of rejecting the cookie. This allows an unauthenticated attacker to supply a crafted session cookie that is accepted as valid session data without knowledge of any configured secret. Because this mechanism is used to load session state, an attacker can manipulate session contents and potentially gain unauthorized access. This vulnerability is fixed in 2.1.2.

## References

- [https://github.com/rack/rack-session/security/advisories/GHSA-33qg-7wpp-89cq](https://github.com/rack/rack-session/security/advisories/GHSA-33qg-7wpp-89cq) (`x_refsource_CONFIRM`)

Affected packages
- `rubyPackages.rack-session` (2.1.1@nixos-25.11, 2.1.1@nixos-unstable)
- `rubyPackages_3_1.rack-session`
- `rubyPackages_3_2.rack-session`
- `rubyPackages_3_3.rack-session` (2.1.1@nixos-25.11, 2.1.1@nixos-unstable)
- `rubyPackages_3_4.rack-session` (2.1.1@nixos-25.11, 2.1.1@nixos-unstable)
- `rubyPackages_4_0.rack-session` (2.1.1@nixos-25.11, 2.1.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507921
