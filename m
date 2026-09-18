From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Traccar: Authenticated Blind SQL Injection in DELETE /api/permissions
Date: Fri, 18 Sep 2026 09:38:18 +0000
Message-ID: <564511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564511
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2641)

## [CVE-2026-52851](https://nvd.nist.gov/vuln/detail/CVE-2026-52851)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Traccar: Authenticated Blind SQL Injection in DELETE /api/permissions**
Traccar is an open source GPS tracking system. Prior to 6.14.0, an authenticated, non-readonly user with access to an object usable in a permission pair can submit DELETE /api/permissions with an extra attacker-controlled JSON key. Permission(LinkedHashMap<String, Long>) in src/main/java/org/traccar/model/Permission.java validates only the first two keys, but DatabaseStorage.removePermission() in src/main/java/org/traccar/storage/DatabaseStorage.java concatenates every map key into the SQL WHERE clause as a column identifier. The extra key therefore becomes attacker-controlled SQL and provides a blind boolean or error oracle that can extract arbitrary database values, including administrator email, password hashes, and salts, or conditionally delete permission rows. Unauthenticated requests are rejected. This issue is fixed in 6.14.0.

### References

- [https://github.com/traccar/traccar/security/advisories/GHSA-jx5h-fxhc-cc9w](https://github.com/traccar/traccar/security/advisories/GHSA-jx5h-fxhc-cc9w) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/traccar/traccar/commit/cd0dbaf5df806139f508cbafaba20b34e62b499e](https://github.com/traccar/traccar/commit/cd0dbaf5df806139f508cbafaba20b34e62b499e) (`x_refsource_MISC`)
- [https://github.com/traccar/traccar/releases/tag/v6.14.0](https://github.com/traccar/traccar/releases/tag/v6.14.0) (`x_refsource_MISC`)

### Affected packages

- `traccar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+traccar+in%3Atitle+-%3E+in%3Atitle))
  - 6.13.0@nixos-26.05
  - 6.13.3@nixos-unstable
Affected package maintainers: cc @frederictobiasc, @ungeskriptet

### Additional comment
```
Needs a backport.
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564511
