From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wb2osz/direwolf <= 1.8 Reachable Assertion DoS
Date: Sun, 11 Jan 2026 16:09:50 +0000
Message-ID: <479073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479073
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-34458](https://nvd.nist.gov/vuln/detail/CVE-2025-34458)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0005)
- affected package maintainers: cc @sarcasticadmin, @lasandell, @Pandapip1

## Description

wb2osz/direwolf (Dire Wolf) versions up to and including 1.8, prior to commit 3658a87, contain a reachable assertion vulnerability in the APRS MIC-E decoder function aprs_mic_e() located in src/decode_aprs.c. When processing a specially crafted AX.25 frame containing a MIC-E message with an empty or truncated comment field, the application triggers an unhandled assertion checking for a non-empty comment. This assertion failure causes immediate process termination, allowing a remote, unauthenticated attacker to cause a denial of service by sending malformed APRS traffic.

Affected packages
- `direwolf` (1.7@nixos-25.05, 1.7@nixos-25.11, 1.7@nixos-unstable)
- `direwolf-unstable` (1.8.1-unstable-2025-11-16@nixos-25.11, 1.8.1-unstable-2025-11-16@nixos-unstable)

## Additional comment
```
Patch: https://github.com/wb2osz/direwolf/commit/3658a878920803bbb69a4567579dcc4d6cb80a92
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479073
