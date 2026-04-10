From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ONNX_Untrusted_Model_Repository_Warnings_Suppressed_by_silent?= =?utf-8?q?=3DTrue_in_onnx.hub.load()_=E2=80=94_Silent_Supply-Chain_Attack?=
Date: Fri, 10 Apr 2026 15:45:07 +0000
Message-ID: <508657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508657
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28500](https://nvd.nist.gov/vuln/detail/CVE-2026-28500)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1039)
- affected package maintainers: cc @acairncross, @ConnorBaker

## Description

Open Neural Network Exchange (ONNX) is an open standard for machine learning interoperability. In versions up to and including 1.20.1, a security control bypass exists in onnx.hub.load() due to improper logic in the repository trust verification mechanism. While the function is designed to warn users when loading models from non-official sources, the use of the silent=True parameter completely suppresses all security warnings and confirmation prompts. This vulnerability transforms a standard model-loading function into a vector for Zero-Interaction Supply-Chain Attacks. When chained with file-system vulnerabilities, an attacker can silently exfiltrate sensitive files (SSH keys, cloud credentials) from the victim's machine the moment the model is loaded. As of time of publication, no known patched versions are available.

## References

- [https://github.com/onnx/onnx/security/advisories/GHSA-hqmj-h5c6-369m](https://github.com/onnx/onnx/security/advisories/GHSA-hqmj-h5c6-369m) (`x_refsource_CONFIRM`)

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `onnx` (1.20.1@nixos-unstable)
- `python312Packages.onnx` (1.19.0@nixos-25.11)
- `python313Packages.onnx` (1.19.0@nixos-25.11, 1.20.1@nixos-unstable)
- `python314Packages.onnx` (1.20.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508657
