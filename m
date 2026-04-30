From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remote Code Execution in Ollama via Update Mechanism
Date: Thu, 30 Apr 2026 08:04:00 +0000
Message-ID: <514992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514992
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42249](https://nvd.nist.gov/vuln/detail/CVE-2026-42249)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1292)
- affected package maintainers: cc @abysssol, @dit7ya, @prusnak

## Description

Ollama for Windows contains a Remote Code Execution vulnerability in its update mechanism due to improper handling of attacker‑controlled HTTP response headers. When downloading updates, the application constructs local file paths using values derived from HTTP headers without validation. These values are passed directly to filepath.Join, allowing path traversal sequences (../) to be resolved and enabling files to be written outside the intended update staging directory.
An attacker who can influence update responses can exploit this flaw to write arbitrary executables to attacker‑chosen locations accessible to the current user, including the Windows Startup directory. This allows execution of arbitrary executables.

Critically, when chained with CVE‑2026‑42248 (Missing Signature Verification for Updates), an attacker can deliver malicious payloads that are written to sensitive locations and executed automatically. Because Ollama for Windows performs silent automatic updates and executes staged binaries without user interaction, this results in automatic and persistent code execution without user awareness.

Maintainers of this project were notified early about this vulnerability, but didn't respond with the details of vulnerability or vulnerable version range. Versions from 0.12.10 to 0.17.5 were tested and confirmed as vulnerable, other versions were not tested but might also be vulnerable.

## References

- https://cert.pl/en/posts/2026/04/CVE-2026-42248/ (`third-party-advisory`)

Affected packages
- `ollama` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-cpu` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-cuda` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-rocm` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `ollama-vulkan` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)
- `pkgsRocm.ollama` (0.12.11@nixos-25.11, 0.21.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514992
