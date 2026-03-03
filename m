From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gradio has SSRF via Malicious `proxy_url` Injection in `gr.load()` Config Processing
Date: Tue, 03 Mar 2026 07:43:39 +0000
Message-ID: <496130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496130
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28416](https://nvd.nist.gov/vuln/detail/CVE-2026-28416)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0507)
- affected package maintainers: cc @pbsds

## Description

Gradio is an open-source Python package designed for quick prototyping. Prior to version 6.6.0, a Server-Side Request Forgery (SSRF) vulnerability in Gradio allows an attacker to make arbitrary HTTP requests from a victim's server by hosting a malicious Gradio Space. When a victim application uses `gr.load()` to load an attacker-controlled Space, the malicious `proxy_url` from the config is trusted and added to the allowlist, enabling the attacker to access internal services, cloud metadata endpoints, and private networks through the victim's infrastructure. Version 6.6.0 fixes the issue.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `python312Packages.gradio` (5.49.1@nixos-25.11)
- `python313Packages.gradio` (5.49.1@nixos-25.11, 6.5.1@nixos-unstable)
- `python314Packages.gradio` (6.5.1@nixos-unstable)
- `pkgsRocm.python3Packages.gradio` (5.49.1@nixos-25.11, 6.5.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gradio-app/gradio/security/advisories/GHSA-jmh7-g254-2cq9
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496130
