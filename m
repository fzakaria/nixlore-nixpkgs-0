From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Connection Secrets not masked in UI when Connection are added via Airflow cli
Date: Fri, 27 Feb 2026 11:34:14 +0000
Message-ID: <494713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494713
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-27555](https://nvd.nist.gov/vuln/detail/CVE-2025-27555)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0374)
- affected package maintainers: cc @bhipple, @gbpdt, @ingenieroariel

## Description

Airflow versions before 2.11.1 have a vulnerability that allows authenticated users with audit log access to see sensitive values in audit logs which they should not see. When sensitive connection parameters were set via airflow CLI, values of those variables appeared in the audit log and were stored unencrypted in the Airflow database. While this risk is limited to users with audit log access, it is recommended to upgrade to Airflow 2.11.1 or a later version, which addresses this issue. Users who previously used the CLI to set connections should manually delete entries with those connection sensitive values from the log table. This is similar but not the same issue as CVE-2024-50378

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.6@nixos-unstable)

## Additional comment
```
Upstream announcement: https://lists.apache.org/thread/nxovkp319jo8vg498gql1yswtb2frbkw
Upstream patch: https://github.com/apache/airflow/commit/3adfc6c40ef552608c9fc05e01b27ef3cac5006a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494713
