From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Event Log detail endpoint bypasses DAG-scoped event log permission filter
Date: Tue, 02 Jun 2026 07:02:15 +0000
Message-ID: <527030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527030
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-46764](https://nvd.nist.gov/vuln/detail/CVE-2026-46764)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1846)
- affected package maintainers: cc @taranarmo

## Description

The Event Log detail endpoint `GET /api/v2/eventLogs/{event_log_id}` in Apache Airflow fetched audit-log rows directly by numeric ID after only the generic Audit Log permission check, while the collection endpoint `GET /api/v2/eventLogs` applied per-Dag scoping. An authenticated UI/API user with audit-log read permission for one Dag could retrieve audit-log entries for any other Dag by guessing or enumerating the numeric event log ID. Affects deployments that rely on per-Dag audit-log scoping. Users are advised to upgrade to `apache-airflow` 3.2.2 or later.

## References

- https://github.com/apache/airflow/pull/67112 (`patch`)
- https://lists.apache.org/thread/ctrbj7q3m86g4qxmo9ponojgmzrcoqpv (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/05/31/14

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.2.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527030
