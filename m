From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: YAML::Syck versions before 1.36 for Perl has missing Null-Terminators which causes Out-of-Bounds Read and potential Information Disclosure
Date: Mon, 29 Dec 2025 18:16:49 +0000
Message-ID: <475110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475110
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-11683](https://nvd.nist.gov/vuln/detail/CVE-2025-11683)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0023)

## Description

YAML::Syck versions before 1.36 for Perl has missing null-terminators which causes out-of-bounds read and potential information disclosure

Missing null terminators in token.c leads to but-of-bounds read which allows adjacent variable to be read

The issue is seen with complex YAML files with a hash of all keys and empty values.  There is no indication that the issue leads to accessing memory outside that allocated to the module.

CVSS CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack vector (AV): ADJACENT_NETWORK
- Attack complexity (AC): LOW
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): HIGH
- Integrity impact (I): NONE
- Availability impact (A): NONE

Affected packages
- `perlPackages.YAMLSyck` (1.34@nixos-25.05, 1.34@nixos-unstable)
- `perl538Packages.YAMLSyck` (1.34@nixos-25.05, 1.34@nixos-unstable)
- `perl540Packages.YAMLSyck` (1.34@nixos-25.05)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475110
