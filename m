From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: getnetbyaddr and getnetbyaddr_r leak stack contents to DNS resovler
Date: Sat, 17 Jan 2026 16:03:59 +0000
Message-ID: <481070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481070
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-0915](https://nvd.nist.gov/vuln/detail/CVE-2026-0915)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0026)
- affected package maintainers: cc @ConnorBaker, @Ma27

## Description

Calling getnetbyaddr or getnetbyaddr_r with a configured nsswitch.conf that specifies the library's DNS backend for networks and queries for a zero-valued network in the GNU C Library version 2.0 to version 2.42 can leak stack contents to the configured DNS resolver.

Affected packages
- `glibc` (2.40-66@nixos-25.05, 2.40-66@nixos-unstable)

## Additional comment
```
Upstream advisory: https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0002;hb=HEAD
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481070
