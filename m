From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP XWD File Parsing Out-Of-Bounds Write Remote Code Execution Vulnerability
Date: Thu, 26 Feb 2026 11:01:31 +0000
Message-ID: <494330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494330
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2045](https://nvd.nist.gov/vuln/detail/CVE-2026-2045)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0319)
- affected package maintainers: cc @jtojnar

## Description

GIMP XWD File Parsing Out-Of-Bounds Write Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of GIMP. User interaction is required to exploit this vulnerability in that the target must visit a malicious page or open a malicious file.

The specific flaw exists within the parsing of XWD files. The issue results from the lack of proper validation of user-supplied data, which can result in a write past the end of an allocated buffer. An attacker can leverage this vulnerability to execute code in the context of the current process. Was ZDI-CAN-28265.

Affected packages
- `gimp` (3.0.4@nixos-25.11, 3.0.6@nixos-unstable)
- `gimp2` (2.10.38@nixos-25.11, 2.10.38@nixos-unstable)
- `gimp3` (3.0.4@nixos-25.11, 3.0.6@nixos-unstable)

## Additional comment
```
Upstream issue: https://gitlab.gnome.org/GNOME/gimp/-/issues/15293
Upstream patch:
* https://gitlab.gnome.org/GNOME/gimp/-/commit/68b27dfb1cbd9b3f22d7fa624dbab8647ee5f275 (master)
* https://gitlab.gnome.org/GNOME/gimp/-/commit/bb896f67942557658b3fbfc67a1c073775c002c7 (gimp-3-0)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494330
