From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beets is Vulnerable to XSS
Date: Wed, 06 May 2026 07:48:15 +0000
Message-ID: <517172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517172
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42052](https://nvd.nist.gov/vuln/detail/CVE-2026-42052)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1383)
- affected package maintainers: cc @pjones, @lovesegfault, @doronbehar, @astratagem

## Description

Beets is the media library management system. Prior to version 2.10.0, the bundled web UI uses Underscore template interpolation mode <%= ... %> for untrusted metadata fields. In this runtime, <%= ... %> is raw insertion and HTML escaping is only performed by <%- ... %>. Rendered output is then inserted with .html(...), allowing attacker-controlled markup to become active DOM. This issue has been patched in version 2.10.0.

## References

- [https://github.com/beetbox/beets/security/advisories/GHSA-3gxm-wfjx-m847](https://github.com/beetbox/beets/security/advisories/GHSA-3gxm-wfjx-m847) (`x_refsource_CONFIRM`)
- [https://github.com/beetbox/beets/releases/tag/v2.10.0](https://github.com/beetbox/beets/releases/tag/v2.10.0) (`x_refsource_MISC`)

Affected packages
- `beets` (2.5.1@nixos-25.11, 2.10.0@nixos-unstable)
- `beets-minimal` (2.5.1@nixos-25.11, 2.10.0@nixos-unstable)
- `pkgsRocm.beets` (2.5.1@nixos-25.11)
- `python312Packages.beets` (2.5.1@nixos-25.11)
- `python313Packages.beets` (2.5.1@nixos-25.11, 2.10.0@nixos-unstable)
- `python314Packages.beets` (2.10.0@nixos-unstable)
- `pkgsRocm.python3Packages.beets` (2.5.1@nixos-25.11)
- `python312Packages.beets-minimal` (2.5.1@nixos-25.11)
- `python313Packages.beets-minimal` (2.5.1@nixos-25.11, 2.10.0@nixos-unstable)
- `python314Packages.beets-minimal` (2.10.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517172
