From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rails Active Support has a possible XSS vulnerability in SafeBuffer#%
Date: Tue, 24 Mar 2026 11:43:55 +0000
Message-ID: <503022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503022
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33170](https://nvd.nist.gov/vuln/detail/CVE-2026-33170)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0744)

## Description

Active Support is a toolkit of support libraries and Ruby core extensions extracted from the Rails framework. Prior to versions 8.1.2.1, 8.0.4.1, and 7.2.3.1, `SafeBuffer#%` does not propagate the `@html_unsafe` flag to the newly created buffer. If a `SafeBuffer` is mutated in place (e.g. via `gsub!`) and then formatted with `%` using untrusted arguments, the result incorrectly reports `html_safe? == true`, bypassing ERB auto-escaping and possibly leading to XSS. Versions 8.1.2.1, 8.0.4.1, and 7.2.3.1 contain a patch.

Affected packages
- `rubyPackages.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_1.activesupport`
- `rubyPackages_3_2.activesupport`
- `rubyPackages_3_3.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_4.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_4_0.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/rails/rails/security/advisories/GHSA-89vf-4333-qx8v
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503022
