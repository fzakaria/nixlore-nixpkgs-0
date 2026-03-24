From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rails Active Storage has a possible DoS vulnerability when in proxy mode via Range requests
Date: Tue, 24 Mar 2026 11:43:59 +0000
Message-ID: <503023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503023
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33174](https://nvd.nist.gov/vuln/detail/CVE-2026-33174)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0745)

## Description

Active Storage allows users to attach cloud and local files in Rails applications. Prior to versions 8.1.2.1, 8.0.4.1, and 7.2.3.1, when serving files through Active Storage's proxy delivery mode, the proxy controller loads the entire requested byte range into memory before sending it. A request with a large or unbounded Range header (e.g. `bytes=0-`) could cause the server to allocate memory proportional to the file size, possibly resulting in a DoS vulnerability through memory exhaustion. Versions 8.1.2.1, 8.0.4.1, and 7.2.3.1 contain a patch.

Affected packages
- `rubyPackages.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_1.activestorage`
- `rubyPackages_3_2.activestorage`
- `rubyPackages_3_3.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_4.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_4_0.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/rails/rails/security/advisories/GHSA-r46p-8f7g-vvvg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503023
