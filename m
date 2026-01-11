From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wb2osz/direwolf <= 1.8 Stack-based Buffer Overflow DoS
Date: Sun, 11 Jan 2026 16:09:35 +0000
Message-ID: <479070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479070
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-34457](https://nvd.nist.gov/vuln/detail/CVE-2025-34457)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0002)
- affected package maintainers: cc @sarcasticadmin, @lasandell, @Pandapip1

## Description

wb2osz/direwolf (Dire Wolf) versions up to and including 1.8, prior to commit 694c954, contain a stack-based buffer overflow vulnerability in the function kiss_rec_byte() located in src/kiss_frame.c. When processing crafted KISS frames that reach the maximum allowed frame length (MAX_KISS_LEN), the function appends a terminating FEND byte without reserving sufficient space in the stack buffer. This results in an out-of-bounds write followed by an out-of-bounds read during the subsequent call to kiss_unwrap(), leading to stack memory corruption or application crashes. This vulnerability may allow remote unauthenticated attackers to trigger a denial-of-service condition.

Affected packages
- `direwolf` (1.7@nixos-25.05, 1.7@nixos-25.11, 1.7@nixos-unstable)
- `direwolf-unstable` (1.8.1-unstable-2025-11-16@nixos-25.11, 1.8.1-unstable-2025-11-16@nixos-unstable)

## Additional comment
```
Patch: https://github.com/wb2osz/direwolf/commit/694c95485b21c1c22bc4682703771dec4d7a374b
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479070
