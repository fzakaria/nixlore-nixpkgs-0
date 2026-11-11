From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite Loop in CMS_encrypt() With an EC Group Order of 1
Date: Wed, 11 Nov 2026 13:15:03 +0000
Message-ID: <586717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586717
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3443)

## [CVE-2026-107496](https://tracker.security.nixos.org/suggestions/by-id/70763) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107496))

**Infinite Loop in CMS_encrypt() With an EC Group Order of 1**
Issue summary: Encrypting a CMS message to an EC certificate whose group order
is 1 may cause CMS_encrypt() or CMS_encrypt_ex() to loop indefinitely.

Impact summary: An attacker able to supply the recipient certificate to an
application performing CMS encryption can cause that application to loop
indefinitely, consuming CPU and resulting in Denial of Service.

CWE: CWE-835: Loop with Unreachable Exit Condition ('Infinite Loop')

Description: CMS_encrypt() and CMS_encrypt_ex() encrypt a message to one or
more recipient certificates and, for an EC recipient, generate an ephemeral
key in the recipient's group. If the certificate declares a group order of 1,
random scalar generation can only produce zero. The key generation routine
then retries without limit while waiting for a nonzero private scalar, so the
call never returns.

The OpenSSL TLS and QUIC implementations do not use this path. An application
is exposed only if it calls CMS_encrypt() or CMS_encrypt_ex() with a recipient
certificate whose EC parameters are attacker-controlled. Certificates with
normal EC group orders do not trigger the loop.

OpenSSL 4.0 and later reject unknown explicit EC groups in default builds.
These versions are affected only when configured with the
enable-ec_explicit_curves option.

The result is a hang that consumes a CPU core until the process is
interrupted, a Denial of Service. The severity is Low because the attacker
must supply the recipient certificate and the application must choose to
encrypt to it; ordinary CMS encryption to trusted recipients is unaffected.

The fix makes EC key generation fail when the group has no valid nonzero
private scalar, instead of retrying indefinitely.

FIPS impact: no
The FIPS modules in 4.1, 4.0, 3.5 and 3.0 are not affected. The FIPS provider
does not support arbitrary explicit EC domain parameters, so an order-1 group
is rejected during key import before the vulnerable key generation path is
reached.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20261110.txt) (`vendor-advisory`)
- [4.1.1 git commit](https://github.com/openssl/openssl/commit/36e15b618decdff1b116eead6747718e6e729ad2) (`patch`)
- [4.0.4 git commit](https://github.com/openssl/openssl/commit/a8531368ddb1f86d2a2782a8b693926bb67b59e7) (`patch`)
- [3.5.10 git commit](https://github.com/openssl/openssl/commit/a0051cfe699bf5a047bc1c4faef65f80f7987366) (`patch`)

## Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle))
  - 3.5.9@master
  - 3.6.5@release-26.05
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle))
  - 3.0.22@release-26.05
- `openssl_1_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_1_1+in%3Atitle))
  - 1.1.1w@release-26.05
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle))
  - 3.5.9@master
  - 3.5.9@release-26.05
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle))
  - 3.6.5@release-26.05
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle))
  - 4.0.3@release-26.05
- `openssl_4_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_1+in%3Atitle))
  - 4.1.0@master
  - 4.1.0@release-26.05
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle))
  - 3.5.9@master
  - 3.6.5@release-26.05
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle))
  - 3.5.9@master
  - 3.6.5@release-26.05

## Affected package maintainers

@thillux, @andir, @balsoft, @pyrox0

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586717
