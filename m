From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rails Active Storage has a possible DoS vulnerability in proxy mode via multi-range requests
Date: Fri, 27 Mar 2026 11:36:55 +0000
Message-ID: <504039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504039
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33658](https://nvd.nist.gov/vuln/detail/CVE-2026-33658)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0788)

## Description

Active Storage allows users to attach cloud and local files in Rails applications. Prior to versions 8.1.2.1, 8.0.4.1, and 7.2.3.1
Active Storage's proxy controller does not limit the number of byte ranges in an HTTP Range header. A request with thousands of small ranges causes disproportionate CPU usage compared to a normal request for the same file, possibly resulting in a DoS vulnerability. Versions 8.1.2.1, 8.0.4.1, and 7.2.3.1 contain a patch.

Affected packages
- `rubyPackages.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_1.activestorage`
- `rubyPackages_3_2.activestorage`
- `rubyPackages_3_3.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_4.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_4_0.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/rails/rails/security/advisories/GHSA-p9fm-f462-ggrg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504039
