From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Text::LineFold versions through 2019.001 for Perl duplicate the output based on the number of special break characters
Date: Sun, 31 May 2026 12:52:31 +0000
Message-ID: <526331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526331
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8594](https://nvd.nist.gov/vuln/detail/CVE-2026-8594)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1781)

## Description

Text::LineFold versions through 2019.001 for Perl duplicate the output based on the number of special break characters.

Text::LineFold splits the input string by specific line break characters (such as VT, FF and others) into segments, but applies the break function to the entire string, not just the segment.

A side effect of this is that the full input can be duplicated for each segment.  Besides being incorrect, this can lead to unexpected resource consumption and possible denial of service.

Note that Text::LineFold is part of the Unicode-LineBreak distribution, which may have a higher version number than the module.

## References

- https://metacpan.org/release/NEZUMI/Unicode-LineBreak-2019.001/source/lib/Text/LineFold.pm#L407-415
- https://security.metacpan.org/patches/U/Unicode-LineBreak/2019.001/CVE-2026-8594-r1.patch (`patch`)
- https://github.com/hatukanezumi/Unicode-LineBreak/pull/6 (`issue-tracking`)
- http://www.openwall.com/lists/oss-security/2026/05/30/6

Affected packages
- `perlPackages.UnicodeLineBreak` (2019.001@nixos-25.11, 2019.001@nixos-unstable)
- `perl5Packages.UnicodeLineBreak` (2019.001@nixos-unstable)
- `perl538Packages.UnicodeLineBreak` (2019.001@nixos-25.11)
- `perl540Packages.UnicodeLineBreak` (2019.001@nixos-25.11)

## Additional comment
```
Patch: https://security.metacpan.org/patches/U/Unicode-LineBreak/2019.001/CVE-2026-8594-r1.patch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526331
