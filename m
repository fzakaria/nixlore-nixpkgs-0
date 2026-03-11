From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghostty affected by arbitrary command execution via control characters in paste and drag-and-drop operations
Date: Wed, 11 Mar 2026 12:21:11 +0000
Message-ID: <498828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498828
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26982](https://nvd.nist.gov/vuln/detail/CVE-2026-26982)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0595)
- affected package maintainers: cc @jcollie, @getchoo, @pluiedev, @Enzime

## Description

Ghostty is a cross-platform terminal emulator. Ghostty allows control characters such as 0x03 (Ctrl+C) in pasted and dropped text. These can be used to execute arbitrary commands in some shell environments. This attack requires an attacker to convince the user to copy and paste or drag and drop malicious text. The attack requires user interaction to be triggered, but the dangerous characters are invisible in most GUI environments so it isn't trivially detected, especially if the string contents are complex. Fixed in Ghostty v1.3.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `ghostty` (1.2.3@nixos-25.11, 1.2.3@nixos-unstable)
- `ghostty-bin` (1.2.3@nixos-25.11, 1.2.3@nixos-unstable)

## Additional comment
```
Unstable: https://github.com/NixOS/nixpkgs/pull/498283
25.11: Unfixed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498828
