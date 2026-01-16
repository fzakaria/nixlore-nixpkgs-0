From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libxml2: libxml2: denial of service via crafted xml catalogs
Date: Fri, 16 Jan 2026 21:01:09 +0000
Message-ID: <480808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480808
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-0992](https://nvd.nist.gov/vuln/detail/CVE-2026-0992)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0014)
- affected package maintainers: cc @jtojnar, @hraban, @nagy, @lukego, @7c6f434c, @Uthar, @gepbird

## Description

A flaw was found in the libxml2 library. This uncontrolled resource consumption vulnerability occurs when processing XML catalogs that contain repeated <nextCatalog> elements pointing to the same downstream catalog. A remote attacker can exploit this by supplying crafted catalogs, causing the parser to redundantly traverse catalog chains. This leads to excessive CPU consumption and degrades application availability, resulting in a denial-of-service condition.

CVSS CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack vector (AV): LOCAL
- Attack complexity (AC): HIGH
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): NONE
- Integrity impact (I): NONE
- Availability impact (A): LOW

Affected packages
- `libxml2` (2.13.8@nixos-25.05, 2.15.1@nixos-unstable)
- `libxml2_13` (2.13.8@nixos-unstable)

## Additional comment
```
Fix MR: https://gitlab.gnome.org/GNOME/libxml2/-/merge_requests/368
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480808
