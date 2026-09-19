From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresqlPackages.pg_partman: security issues < 5.5.0
Date: Sat, 19 Sep 2026 09:50:23 +0000
Message-ID: <564862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564862
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2665)

## [CVE-2026-61818](https://nvd.nist.gov/vuln/detail/CVE-2026-61818)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pg_partman SQL injection in undo partition time encoder**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, undo_partition() reads part_config.time_encoder as unrestricted text and interpolates it without identifier quoting into a dynamically executed SELECT statement. A role with partman_user access can store SQL rather than a function name, and the SQL executes with the privileges of the caller that invokes undo_partition(). The function is not part of the default background-worker path, which limits the automatic superuser escalation described by the related create-partition vulnerability, but a privileged caller can still have its available confidentiality, integrity, and availability permissions abused. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-fm3m-9fh7-mqfc](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-fm3m-9fh7-mqfc) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

## [CVE-2026-61820](https://nvd.nist.gov/vuln/detail/CVE-2026-61820)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pg_partman privilege escalation via SQL injection when inheriting template properties**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, inherit_template_properties() manually surrounds primary-key column names from pg_attribute.attname with double quotes without escaping embedded double-quote characters. A partman_user who owns a template table can create a crafted column name that breaks out of the generated ALTER TABLE ADD PRIMARY KEY identifier when the background worker applies the key to a child partition. The generated SQL then executes with pg_partman_bgw.role privileges, which default to PostgreSQL superuser, permitting database-wide compromise and operating-system command execution as the PostgreSQL service account. The crafted catalog identifier persists until removed and can trigger again during later partition creation. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-xqxh-6hh3-974m](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-xqxh-6hh3-974m) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

## [CVE-2026-61781](https://nvd.nist.gov/vuln/detail/CVE-2026-61781)

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pg_partman has privilege escalation through SQL injection in create_partition_time()**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, create_partition_time() reads the writable part_config.time_encoder text value and interpolates it without identifier quoting into a dynamically executed SELECT statement. A role with the documented partman_user INSERT and UPDATE privileges can store SQL rather than a function name. When pg_partman_bgw later creates a child partition for a text- or UUID-keyed set, the worker executes the stored SQL with pg_partman_bgw.role privileges, which default to PostgreSQL superuser. The persistent configuration row can repeatedly restore elevated access on later maintenance ticks, and successful exploitation can permit database-wide compromise and operating-system command execution as the PostgreSQL service account. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-742w-3j7c-qwvp](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-742w-3j7c-qwvp) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

## [CVE-2026-61821](https://nvd.nist.gov/vuln/detail/CVE-2026-61821)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**pg_partman authorization bypass to move child tables between schemas during retention**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, drop_partition_id() and drop_partition_time() use part_config.retention_schema as the target for ALTER TABLE SET SCHEMA and accept any nonempty schema name. A role with partman_user access can select a target schema where the role lacks the normal CREATE privilege, and the background worker performs the relocation with pg_partman_bgw.role privileges, which default to PostgreSQL superuser, bypassing the authorization check that a normal ALTER TABLE SET SCHEMA operation would enforce. This permits unauthorized relocation of retained child tables between schemas. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-pxp2-x8cf-rfhc](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-pxp2-x8cf-rfhc) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

## [CVE-2026-61819](https://nvd.nist.gov/vuln/detail/CVE-2026-61819)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pg_partman privilege escalation via SQL injection in when using pg_jobmon and encountering exception**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, when pg_jobmon is installed and part_config.jobmon is true, exception handlers in multiple pg_partman functions place p_parent_table verbatim inside a SQL string literal used to call pg_jobmon.add_job(). A partman_user can create a parent-table name containing a single quote that terminates the literal and injects SQL when an affected exception path runs. If pg_partman_bgw reaches that path, the injected SQL executes with pg_partman_bgw.role privileges, which default to PostgreSQL superuser, permitting database-wide compromise and operating-system command execution as the PostgreSQL service account. The persistent part_config row can trigger the escalation again on later maintenance ticks. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-gv5h-j2cm-rhc3](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-gv5h-j2cm-rhc3) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

## [CVE-2026-61822](https://nvd.nist.gov/vuln/detail/CVE-2026-61822)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**pg_partman disable maintenance for all partition sets**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, run_maintenance() handles exceptions outside the loop that processes rows from part_config, so an exception for one partition set immediately terminates the loop and skips every later set. A role with partman_user access can insert or update a row that reliably fails and assign it a low maintenance_order value so it is processed before legitimate rows. Repeated maintenance ticks then abort before legitimate partition sets are maintained, causing database-wide loss of automated partition maintenance. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-9m6c-hw23-c6h2](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-9m6c-hw23-c6h2) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

### Additional comment
```
Needs a backport
```
## [CVE-2026-61817](https://nvd.nist.gov/vuln/detail/CVE-2026-61817)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pg_partman privilege escalation via SQL injection in several functions via time decoder**
pg_partman is a PostgreSQL extension that manages partitioned tables by time or ID. Prior to 5.5.0, run_maintenance(), show_partitions(), show_partition_info(), undo_partition(), and partition_data_time() interpolate the writable part_config.time_dncoder text value without identifier quoting into dynamic SQL. A role with the documented partman_user privileges can store SQL rather than a decoder function name. When an affected operation later uses the poisoned value, including pg_partman_bgw maintenance for a text- or UUID-keyed set, the SQL executes with the operation's privileges, which can be the default PostgreSQL superuser background-worker role. The persistent row can restore elevated access on later ticks, and successful exploitation can permit database-wide compromise and operating-system command execution as the PostgreSQL service account. This issue is fixed in version 5.5.0.

### References

- [https://github.com/pgpartman/pg_partman/security/advisories/GHSA-gmw2-52wc-258g](https://github.com/pgpartman/pg_partman/security/advisories/GHSA-gmw2-52wc-258g) (`x_refsource_CONFIRM`)
- [https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361](https://github.com/pgpartman/pg_partman/commit/ba9405542acf24dd881845b935cab8b165854361) (`x_refsource_MISC`)
- [https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0](https://github.com/pgpartman/pg_partman/releases/tag/v5.5.0) (`x_refsource_MISC`)

### Affected packages

- `postgresqlPackages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql14Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql15Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql16Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql17Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql18Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
- `postgresql19Packages.pg_partman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_partman+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ggPeti

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564862
