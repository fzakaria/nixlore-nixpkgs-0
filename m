From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Apache_Airflow:_Authenticated_RCE_via_XCom_PATCH_endpoint_?= =?utf-8?q?=E2=80=94_XComUpdateBody_missing_FORBIDDEN=5FXCOM=5FKEYS_valida?= =?utf-8?q?tor?=
Date: Tue, 02 Jun 2026 07:02:05 +0000
Message-ID: <527027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527027
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42359](https://nvd.nist.gov/vuln/detail/CVE-2026-42359)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1843)
- affected package maintainers: cc @taranarmo

## Description

A bug in Apache Airflow's XCom PATCH endpoint `PATCH /api/v2/xcomEntries/{key}` allowed an authenticated UI/API user with XCom write permission on a Dag to set XCom entries under reserved key names (e.g. `return_value`) that the matching POST endpoint already validated against `FORBIDDEN_XCOM_KEYS`. The endpoint also accepted serialized payload shapes the triggerer's deserializer treats as code; combined, this allowed RCE on the triggerer when the affected task next deferred. Affects deployments where untrusted users have XCom write permission on Dags that defer to the triggerer. This is a fix-bypass of CVE-2026-33858: PR #64148 added the `FORBIDDEN_XCOM_KEYS` validator only on the POST/set path; the PATCH path was not covered. Users who already upgraded for CVE-2026-33858 should additionally upgrade to `apache-airflow` 3.2.2 or later to cover the PATCH-path bypass.

## References

- https://github.com/apache/airflow/pull/65915 (`patch`)
- https://lists.apache.org/thread/g8dqykpf1p90tysq8tln4qtkqwb1038s (`vendor-advisory`)
- https://www.cve.org/CVERecord?id=CVE-2026-33858 (`related`)

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.2.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527027
