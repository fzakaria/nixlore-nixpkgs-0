From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: per-DAG RBAC bypass on /ui/partitioned_dag_runs endpoints
Date: Tue, 02 Jun 2026 07:01:16 +0000
Message-ID: <527011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527011
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41014](https://nvd.nist.gov/vuln/detail/CVE-2026-41014)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1827)
- affected package maintainers: cc @taranarmo

## Description

The partitioned_dag_runs endpoints in the Airflow UI enforced only asset-level access control, not per-Dag authorization. An authenticated UI/API user with global Asset:read permission could enumerate partition run state, schedule configuration, and asset wiring for Dags they were not authorized to read. Affects deployments that rely on per-Dag read scoping while granting users broader Asset access. Users are advised to upgrade to `apache-airflow` 3.2.2 or later.

## References

- https://github.com/apache/airflow/pull/65344 (`patch`)
- https://lists.apache.org/thread/12nbzwwby7g883w2j13gn7ny1545xob9 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/05/31/4

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.2.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527011
