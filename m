From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Signature Verification for Updates in Ollama
Date: Thu, 30 Apr 2026 08:04:07 +0000
Message-ID: <514995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514995
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42248](https://nvd.nist.gov/vuln/detail/CVE-2026-42248)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1295)
- affected package maintainers: cc @abysssol, @dit7ya, @prusnak

## Description

Ollama for Windows does not perform integrity or authenticity verification of downloaded update executables. Unlike other platforms, the Windows implementation of the update verification routine unconditionally returns success so no digital signature or trust validation is performed before staging or executing update payloads, enabling attacker‑supplied executables to be accepted and later executed by the application.

Critically, Ollama for Windows performs silent automatic updates, so the malicious payload may be installed automatically without user awareness.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514995
