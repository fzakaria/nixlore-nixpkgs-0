From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Disclosure of secrets to UI via kwargs
Date: Tue, 24 Feb 2026 00:14:43 +0000
Message-ID: <493488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493488
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-65995](https://nvd.nist.gov/vuln/detail/CVE-2025-65995)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0302)
- affected package maintainers: cc @bhipple, @gbpdt, @ingenieroariel

## Description

When a DAG failed during parsing, Airflow’s error-reporting in the UI could include the full kwargs passed to the operators. If those kwargs contained sensitive values (such as secrets), they might be exposed in the UI tracebacks to authenticated users who had permission to view that DAG. 

The issue has been fixed in Airflow 3.1.4 and 2.11.1, and users are strongly advised to upgrade to prevent potential disclosure of sensitive information.

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.6@nixos-unstable)

## Additional comment
```
http://www.openwall.com/lists/oss-security/2025/12/12/2
https://lists.apache.org/thread/1qzlrjo2wmlzs0rrgzgslj2pzkor0dr2
https://github.com/apache/airflow/pull/58252
https://github.com/apache/airflow/pull/61883
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493488
