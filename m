From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_GDAL_3.1.0_through_3.13.0,_scanForGeometryContainers_in_the_?= =?utf-8?q?netCDF_driver_=E2=80=A6?=
Date: Thu, 28 May 2026 18:10:32 +0000
Message-ID: <525297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525297
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-49014](https://nvd.nist.gov/vuln/detail/CVE-2026-49014)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1761)
- affected package maintainers: cc @imincik, @autra, @l0b0, @nh2, @nialov, @dotlambda, @MarcWeber, @sikmir, @willcohen

## Description

In GDAL 3.1.0 through 3.13.0, scanForGeometryContainers in the netCDF driver allows code execution via a stack-based buffer overflow. It reads a geometry attribute into a fixed-size stack buffer without validating the attribute length. The attacker embeds the exploit as an oversized geometry attribute in a crafted NetCDF file. This achieves arbitrary code execution on the server running GDAL. This is in frmts/netcdf/netcdfsg.cpp.

## References

- https://github.com/OSGeo/gdal/issues/14594 (`exploit`)

**7.4 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

Affected packages
- `gdal` (3.11.4@nixos-25.11, 3.12.4@nixos-unstable)
- `gdalMinimal` (3.11.4@nixos-25.11, 3.12.4@nixos-unstable)
- `python312Packages.gdal` (3.11.4@nixos-25.11)
- `python313Packages.gdal` (3.11.4@nixos-25.11, 3.12.4@nixos-unstable)
- `python314Packages.gdal` (3.12.4@nixos-unstable)

## Additional comment
```
Patch: https://github.com/OSGeo/gdal/commit/c49254dc6380af2f02ff43ca79e3cf7c1bc82f01 (master)
Patch: https://github.com/OSGeo/gdal/commit/50eea7456d83c9586f112ef96b43249372839dea (3.13)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525297
