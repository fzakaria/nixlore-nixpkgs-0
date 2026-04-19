From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Bad example of BashOperator shell injection via dag_run.conf
Date: Sun, 19 Apr 2026 15:26:46 +0000
Message-ID: <511461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511461
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30898](https://nvd.nist.gov/vuln/detail/CVE-2026-30898)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1192)
- affected package maintainers: cc @taranarmo

## Description

An example of BashOperator in Airflow documentation suggested a way of passing dag_run.conf in the way that could cause unsanitized user input to be used to escalate privileges of UI user to allow execute code on worker. Users should review if any of their own DAGs have adopted this incorrect advice.

## References

- https://github.com/apache/airflow/pull/64129 (`patch`)
- https://lists.apache.org/thread/26zmhfj1t95c1hld2r14ho81nzh1bdc8 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/17/7

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511461
