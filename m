From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RAUC: Improper Signing of Plain Bundles Exceeding 2 GiB
Date: Wed, 01 Apr 2026 06:56:55 +0000
Message-ID: <505606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505606
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34155](https://nvd.nist.gov/vuln/detail/CVE-2026-34155)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0921)
- affected package maintainers: cc @Emantor

## Description

RAUC controls the update process on embedded Linux systems. Prior to version 1.15.2, RAUC bundles using the 'plain' format exceeding a payload size of 2 GiB cause an integer overflow which results in a signature which covers only the first few bytes of the payload. Given such a bundle with a legitimate signature, an attacker can modify the part of the payload which is not covered by the signature. This issue has been patched in version 1.15.2.

Affected packages
- `rauc` (1.15.1@nixos-25.11, 1.15.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/rauc/rauc/security/advisories/GHSA-6hj7-q844-m2hx
Patch: https://github.com/rauc/rauc/commit/4fb7c798d6ae412344fb8f8d310d773046af3441
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505606
