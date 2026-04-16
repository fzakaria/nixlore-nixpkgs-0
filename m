From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Sensitive Azure Service Bus connection string (and possibly other providers) exposed to users with view access
Date: Thu, 16 Apr 2026 07:37:16 +0000
Message-ID: <510501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510501
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25219](https://nvd.nist.gov/vuln/detail/CVE-2026-25219)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1121)
- affected package maintainers: cc @taranarmo

## Description

The `access_key` and `connection_string` connection properties were not marked as sensitive names in secrets masker. This means that user with read permission could see the values in Connection UI, as well as when Connection was accidentaly logged to logs, those values could be seen in the logs. Azure Service Bus used those properties to store sensitive values. Possibly other providers could be also affected if they used the same fields to store sensitive data.

If you used Azure Service Bus connection with those values set or if you have other connections with those values storing sensitve values, you should upgrade Airflow to 3.1.8

## References

- https://github.com/apache/airflow/pull/61580 (`patch`)
- https://github.com/apache/airflow/pull/61582 (`patch`)
- https://lists.apache.org/thread/t4dlmqkn0njz4chk3g7mdgzb96y4ttqh (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/15/3

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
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
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510501
