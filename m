From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crypt::URandom versions from 0.41 before 0.55 for Perl is vulnerable to a heap buffer overflow in the XS function crypt_urandom_getrandom()
Date: Tue, 17 Feb 2026 20:52:06 +0000
Message-ID: <491497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491497
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2474](https://nvd.nist.gov/vuln/detail/CVE-2026-2474)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0266)
- affected package maintainers: cc @stigtsp

## Description

Crypt::URandom versions from 0.41 before 0.55 for Perl is vulnerable to a heap buffer overflow in the XS function crypt_urandom_getrandom().

The function does not validate that the length parameter is non-negative. If a negative value (e.g. -1) is supplied, the expression length + 1u causes an integer wraparound, resulting in a zero-byte allocation. The subsequent call to getrandom(data, length, GRND_NONBLOCK) passes the original negative value, which is implicitly converted to a large unsigned value (typically SIZE_MAX). This can result in writes beyond the allocated buffer, leading to heap memory corruption and application crash (denial of service).

In common usage, the length argument is typically hardcoded by the caller, which reduces the likelihood of attacker-controlled exploitation. Applications that pass untrusted input to this parameter may be affected.

Affected packages
- `perlPackages.CryptURandom` (0.54@nixos-25.11, 0.54@nixos-unstable)
- `perl5Packages.CryptURandom` (0.54@nixos-unstable)
- `perl538Packages.CryptURandom` (0.54@nixos-25.11)
- `perl540Packages.CryptURandom` (0.54@nixos-25.11)

## Additional comment
```
Upstream changelog: https://metacpan.org/release/DDICK/Crypt-URandom-0.55/source/Changes#L6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491497
