From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: 3.x - Nested Variable Secret Values Bypass Redaction via max_depth=1
Date: Sun, 19 Apr 2026 15:26:51 +0000
Message-ID: <511463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511463
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32690](https://nvd.nist.gov/vuln/detail/CVE-2026-32690)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1194)
- affected package maintainers: cc @taranarmo

## Description

Secrets in Variables saved as JSON dictionaries were not properly redacted - in case thee variables were retrieved by the user the secrets stored as nested fields were not masked.

If you do not store variables with sensitive values in JSON form, you are not affected. Otherwise please upgrade to Apache Airflow 3.2.0 that has the fix implemented

## References

- https://github.com/apache/airflow/pull/63480 (`patch`)
- https://lists.apache.org/thread/7rnzxofntcznqxnhsmjvvlvygwph7rn5 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/17/6

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511463
