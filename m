From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-dotenv: Symlink following in set_key allows arbitrary file overwrite via cross-device rename fallback
Date: Wed, 22 Apr 2026 14:50:56 +0000
Message-ID: <512404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512404
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28684](https://nvd.nist.gov/vuln/detail/CVE-2026-28684)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1201)
- affected package maintainers: cc @erikarvstedt

## Description

python-dotenv reads key-value pairs from a .env file and can set them as environment variables. Prior to version 1.2.2, `set_key()` and `unset_key()` in python-dotenv follow symbolic links when rewriting `.env` files, allowing a local attacker to overwrite arbitrary files via a crafted symlink when a cross-device rename fallback is triggered. Users should upgrade to v.1.2.2 or, as a workaround, apply the patch manually.

## References

- [https://github.com/theskumar/python-dotenv/security/advisories/GHSA-mf9w-mj56-hr94](https://github.com/theskumar/python-dotenv/security/advisories/GHSA-mf9w-mj56-hr94) (`x_refsource_CONFIRM`)
- [https://github.com/theskumar/python-dotenv/commit/790c5c02991100aa1bf41ee5330aca75edc51311](https://github.com/theskumar/python-dotenv/commit/790c5c02991100aa1bf41ee5330aca75edc51311) (`x_refsource_MISC`)

**6.6 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:N/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `python312Packages.python-dotenv` (1.1.1@nixos-25.11)
- `python313Packages.python-dotenv` (1.1.1@nixos-25.11, 1.2.1@nixos-unstable)
- `python314Packages.python-dotenv` (1.2.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512404
