From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rails Active Support has a possible ReDoS vulnerability in number_to_delimited
Date: Tue, 24 Mar 2026 11:43:31 +0000
Message-ID: <503016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503016
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33169](https://nvd.nist.gov/vuln/detail/CVE-2026-33169)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0738)

## Description

Active Support is a toolkit of support libraries and Ruby core extensions extracted from the Rails framework. `NumberToDelimitedConverter` uses a lookahead-based regular expression with `gsub!` to insert thousands delimiters. Prior to versions 8.1.2.1, 8.0.4.1, and 7.2.3.1, the interaction between the repeated lookahead group and `gsub!` can produce quadratic time complexity on long digit strings. Versions 8.1.2.1, 8.0.4.1, and 7.2.3.1 contain a patch.

Affected packages
- `rubyPackages.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_1.activesupport`
- `rubyPackages_3_2.activesupport`
- `rubyPackages_3_3.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_4.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_4_0.activesupport` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/rails/rails/security/advisories/GHSA-cg4j-q9v8-6v38
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503016
