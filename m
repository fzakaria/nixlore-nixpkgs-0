From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BentoML has a Server-Side Template Injection via unsandboxed Jinja2 Environment in Dockerfile generation
Date: Wed, 08 Apr 2026 12:19:13 +0000
Message-ID: <507891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507891
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35044](https://nvd.nist.gov/vuln/detail/CVE-2026-35044)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0971)
- affected package maintainers: cc @natsukium, @happysalada

## Description

BentoML is a Python library for building online serving systems optimized for AI apps and model inference. Prior to 1.4.38, the Dockerfile generation function generate_containerfile() in src/bentoml/_internal/container/generate.py uses an unsandboxed jinja2.Environment with the jinja2.ext.do extension to render user-provided dockerfile_template files. When a victim imports a malicious bento archive and runs bentoml containerize, attacker-controlled Jinja2 template code executes arbitrary Python directly on the host machine, bypassing all container isolation. This vulnerability is fixed in 1.4.38.

## References

- [https://github.com/bentoml/BentoML/security/advisories/GHSA-v959-cwq9-7hr6](https://github.com/bentoml/BentoML/security/advisories/GHSA-v959-cwq9-7hr6) (`x_refsource_CONFIRM`)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `python312Packages.bentoml` (1.4.29@nixos-25.11)
- `python313Packages.bentoml` (1.4.29@nixos-25.11, 1.4.33@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507891
