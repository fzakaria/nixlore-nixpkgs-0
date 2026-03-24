From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rails Active Storage has possible Path Traversal in DiskService
Date: Tue, 24 Mar 2026 11:43:42 +0000
Message-ID: <503019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503019
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33195](https://nvd.nist.gov/vuln/detail/CVE-2026-33195)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0741)

## Description

Active Storage allows users to attach cloud and local files in Rails applications. Prior to versions 8.1.2.1, 8.0.4.1, and 7.2.3.1, Active Storage's `DiskService#path_for` does not validate that the resolved filesystem path remains within the storage root directory. If a blob key containing path traversal sequences (e.g. `../`) is used, it could allow reading, writing, or deleting arbitrary files on the server. Blob keys are expected to be trusted strings, but some applications could be passing user input as keys and would be affected. Versions 8.1.2.1, 8.0.4.1, and 7.2.3.1 contain a patch.

Affected packages
- `rubyPackages.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_1.activestorage`
- `rubyPackages_3_2.activestorage`
- `rubyPackages_3_3.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_3_4.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)
- `rubyPackages_4_0.activestorage` (7.2.3@nixos-25.11, 7.2.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/rails/rails/security/advisories/GHSA-9xrj-h377-fr87
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503019
