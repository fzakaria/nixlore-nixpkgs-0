From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stored XSS via unsafe YAML parsing in MLflow
Date: Wed, 08 Apr 2026 12:22:10 +0000
Message-ID: <507918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507918
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33865](https://nvd.nist.gov/vuln/detail/CVE-2026-33865)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0997)
- affected package maintainers: cc @tbenst

## Description

MLflow is vulnerable to Stored Cross-Site Scripting (XSS) caused by unsafe parsing of YAML-based MLmodel artifacts in its web interface. An authenticated attacker can upload a malicious MLmodel file containing a payload that executes when another user views the artifact in the UI. This allows actions such as session hijacking or performing operations on behalf of the victim.

This issue affects MLflow version through 3.10.1

## References

- https://github.com/mlflow/mlflow/pull/21435 (`patch`)
- https://cert.pl/en/posts/2026/04/CVE-2026-33865/ (`third-party-advisory`)

Affected packages
- `mlflow-server` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)
- `pkgsRocm.mlflow-server` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)
- `python312Packages.mlflow` (3.3.1@nixos-25.11)
- `python313Packages.mlflow` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)
- `python314Packages.mlflow` (3.8.1@nixos-unstable)
- `pkgsRocm.python3Packages.mlflow` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507918
