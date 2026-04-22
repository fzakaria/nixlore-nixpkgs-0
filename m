From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scanf %mc off-by-one heap buffer overflow
Date: Wed, 22 Apr 2026 14:51:11 +0000
Message-ID: <512409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512409
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5450](https://nvd.nist.gov/vuln/detail/CVE-2026-5450)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1206)
- affected package maintainers: cc @balsoft, @pyrox0, @infinisil, @Ma27, @ConnorBaker

## Description

Calling the scanf family of functions with a %mc (malloc'd character match) in the GNU C Library version 2.7 to version 2.43 with a format width specifier with an explicit width greater than 1024 could result in a one byte heap buffer overflow.

## References

- https://sourceware.org/bugzilla/show_bug.cgi?id=CVE-2026-5450 (`issue-tracking`)
- https://inbox.sourceware.org/libc-announce/b11f0003-6ec1-4bd6-b9de-9e38a4efeca3@redhat.com/T/#u (`mailing-list`)

Affected packages
- `glibc` (2.40-218@nixos-25.11, 2.42-51@nixos-unstable)

## Additional comment
```
https://www.openwall.com/lists/oss-security/2026/04/20/9
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512409
