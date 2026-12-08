From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MLflow through 3.18.0 SSRF via AI Gateway LiteLLM aws_bedrock_runtime_endpoint
Date: Tue, 08 Dec 2026 14:08:11 +0000
Message-ID: <599299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599299
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3823)

## [CVE-2026-142248](https://tracker.security.nixos.org/suggestions/by-id/83643) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142248))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**MLflow through 3.18.0 SSRF via AI Gateway LiteLLM aws_bedrock_runtime_endpoint**
MLflow through 3.18.0 contains a server-side request forgery vulnerability in the AI Gateway LiteLLM provider that allows gateway users to redirect upstream requests by supplying unchecked host parameters. Attackers can set aws_bedrock_runtime_endpoint in request payloads to loopback or private network addresses, making the MLflow server send provider requests to internal hosts.

### References

- https://github.com/mlflow/mlflow/commit/21a531c5328605ffc4446b32eae18a71331916a0 (`patch`)
- https://github.com/mlflow/mlflow/blob/v3.18.0/mlflow/utils/validation.py#L1187-L1193 (`technical-description`)
- https://github.com/mlflow/mlflow/blob/v3.18.0/mlflow/gateway/providers/litellm.py#L114-L167 (`technical-description`)
- [VulnCheck Advisory: MLflow through 3.18.0 SSRF via AI Gateway LiteLLM aws_bedrock_runtime_endpoint](https://www.vulncheck.com/advisories/mlflow-through-3.18.0-ssrf-via-ai-gateway-litellm-aws-bedrock-runtime-endpoint) (`third-party-advisory`)

## Affected packages

- `mlflow-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mlflow-server+in%3Atitle))
  - 3.18.0@master
  - 3.12.0@release-26.05
  - 3.18.0@release-26.11
- `pkgsRocm.mlflow-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.mlflow-server+in%3Atitle))
  - 3.12.0@release-26.05
- `python313Packages.mlflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.mlflow+in%3Atitle))
  - 3.18.0@master
  - 3.12.0@release-26.05
  - 3.18.0@release-26.11
- `python314Packages.mlflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.mlflow+in%3Atitle))
  - 3.18.0@master
  - 3.12.0@release-26.05
  - 3.18.0@release-26.11
- `pkgsRocm.python3Packages.mlflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.mlflow+in%3Atitle))
  - 3.12.0@release-26.05

## Affected package maintainers

@gquetel, @GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599299
