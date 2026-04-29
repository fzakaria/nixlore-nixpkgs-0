From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.dolphin: Sandbox escape due to faulty FileManager1 implementation
Date: Wed, 29 Apr 2026 08:38:34 +0000
Message-ID: <514681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514681
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41525](https://nvd.nist.gov/vuln/detail/CVE-2026-41525)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1288)
- affected package maintainers: cc @nyanloutre, @peterhoeg, @NickCao, @ilya-fedin, @FRidh, @bkchr, @LunNova, @mjm, @K900, @ttuegel, @SuperSandro2000

## Description

KDE Dolphin before 25.12.3 allows applications in a Flatpak (or with AppArmor confinement) to open folders outside of the application sandbox without additional scrutiny. Dolphin's implementation of the FileManager1 protocol allows the path given to be any type of file, including scripts or executables. (By default, Dolphin will then prompt the user to determine if they want to launch a script or executable; however, the intended behavior is to block the attempted action, not present a consent prompt.)

## References

- https://kde.org/info/security/advisory-20260427-2.txt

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
- `kdePackages.dolphin` (25.08.3@nixos-25.11, 26.04.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514681
