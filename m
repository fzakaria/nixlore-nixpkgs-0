From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_KDE_KCoreAddons_before_6.25,_KShell::quoteArgs_is_intended_t?= =?utf-8?q?o_safely_=E2=80=A6?=
Date: Wed, 29 Apr 2026 08:38:41 +0000
Message-ID: <514682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514682
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41526](https://nvd.nist.gov/vuln/detail/CVE-2026-41526)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1289)
- affected package maintainers: cc @K900, @bkchr, @nyanloutre, @FRidh, @ilya-fedin, @NickCao, @SuperSandro2000, @ttuegel, @mjm, @LunNova, @peterhoeg

## Description

In KDE KCoreAddons before 6.25, KShell::quoteArgs is intended to safely quote arguments so that they can be passed to a shell command. This parsing does not adequately handle metacharacters, leading to an escape from the shell. All applications relying on this method in a security-critical path to handle user input are affected and could be exploited. In particular, because sendInput() sends a string to a terminal, a control character such as \x01 can be used during injection.

## References

- https://github.com/KDE/kcoreaddons/blob/50d360736c399502fedf203e95482b0d0e5a3ea2/src/lib/util/kshell.h#L43-L49
- https://kde.org/info/security/advisory-20260427-1.txt

**6.5 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `libsForQt5.kcoreaddons` (5.116.0@nixos-25.11, 5.116.0@nixos-unstable)
- `kdePackages.kcoreaddons` (6.20.0@nixos-25.11, 6.25.0@nixos-unstable)
- `plasma5Packages.kcoreaddons` (5.116.0@nixos-25.11, 5.116.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514682
