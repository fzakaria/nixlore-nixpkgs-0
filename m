From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Arbitrary import in custom deadline-reference deserialization
Date: Tue, 02 Jun 2026 07:01:18 +0000
Message-ID: <527012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527012
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45360](https://nvd.nist.gov/vuln/detail/CVE-2026-45360)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1828)
- affected package maintainers: cc @taranarmo

## Description

Apache Airflow's scheduler-side deadline-reference decoder (`SerializedCustomReference.deserialize_reference`) imported and dispatched arbitrary class paths drawn from DAG-author-controlled serialized state without an allowlist or plugin-registry gate. A DAG author whose code reaches the scheduler — the default on single-host deployments where the DAG bundle is importable from the scheduler process — could embed a custom `DeadlineReference` whose serialized form named an attacker-controlled module path, causing the scheduler to `import_string(...)` and instantiate that class with a live SQLAlchemy session attached. Affects deployments where DAG-author code is less trusted than the scheduler process. Users are advised to upgrade to `apache-airflow` 3.2.2 or later.

## References

- https://github.com/apache/airflow/pull/66737 (`patch`)
- https://lists.apache.org/thread/q227dghjwgfz8xsxrf2pwpz4wk43zm83 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/05/31/12

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.2.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527012
