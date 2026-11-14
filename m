From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MLflow < 3.18.0 Path Traversal via model_id in log_outputs API
Date: Sat, 14 Nov 2026 12:35:02 +0000
Message-ID: <588147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588147
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3488)

## [CVE-2026-127202](https://tracker.security.nixos.org/suggestions/by-id/71975) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-127202))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**MLflow < 3.18.0 Path Traversal via model_id in log_outputs API**
MLflow before 3.18.0 using the FileStore backend contains a path traversal vulnerability that allows unauthenticated remote attackers to write files outside the intended run directory by supplying a malicious model_id parameter to the log outputs API. Attackers can exploit the unvalidated model_id containing ../ sequences via the POST /api/3.0/mlflow/runs/outputs endpoint to create directories and write a meta.yaml file at arbitrary filesystem locations, limited only by the server account's permissions. FileStore was the default backend before 3.7.0 and is opt-in afterward through MLFLOW_ALLOW_FILE_STORE.

### References

- [Release Notes](https://github.com/mlflow/mlflow/releases/tag/v3.18.0) (`release-notes`)
- [Pull Request](https://github.com/mlflow/mlflow/pull/27131) (`issue-tracking`, `patch`)
- [Patch Commit](https://github.com/mlflow/mlflow/commit/ab5fc795eedc22348253cf687818cf2a16c15282) (`issue-tracking`, `patch`)
- [VulnCheck Advisory: MLflow < 3.18.0 Path Traversal via model_id in log_outputs API](https://www.vulncheck.com/advisories/mlflow-path-traversal-via-model-id-in-log-outputs-api) (`third-party-advisory`)

## Affected packages

- `mlflow-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mlflow-server+in%3Atitle))
  - 3.17.1@master
  - 3.12.0@release-26.05
- `pkgsRocm.mlflow-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.mlflow-server+in%3Atitle))
  - 3.12.0@release-26.05
- `python313Packages.mlflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.mlflow+in%3Atitle))
  - 3.17.1@master
  - 3.12.0@release-26.05
- `python314Packages.mlflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.mlflow+in%3Atitle))
  - 3.17.1@master
  - 3.12.0@release-26.05
- `pkgsRocm.python3Packages.mlflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.mlflow+in%3Atitle))
  - 3.12.0@release-26.05
- `python313Packages.mlflow-skinny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.mlflow-skinny+in%3Atitle))
  - 3.17.1@master
  - 3.12.0@release-26.05
- `python314Packages.mlflow-skinny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.mlflow-skinny+in%3Atitle))
  - 3.17.1@master
  - 3.12.0@release-26.05

## Affected package maintainers

@GaetanLepage, @gquetel

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588147
