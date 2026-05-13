From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LWP::UserAgent versions before 6.83 for Perl leak Authorization and Proxy-Authorization headers on cross-origin redirects
Date: Wed, 13 May 2026 09:07:12 +0000
Message-ID: <519709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519709
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8368](https://nvd.nist.gov/vuln/detail/CVE-2026-8368)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1546)

## Description

LWP::UserAgent versions before 6.83 for Perl leak Authorization and Proxy-Authorization headers on cross-origin redirects.

On a 3xx response, the redirect handler strips only Host and Cookie before issuing the follow-up request. Caller-supplied Authorization and Proxy-Authorization headers are sent unchanged to the redirect target, including across scheme, host, or port changes.

A redirect to an attacker controlled host therefore discloses the caller's credentials to that host.

## References

- https://github.com/libwww-perl/libwww-perl/commit/9c4aeb6f2dd32f2b7eaf2d7827cade31ea6cb2c6.patch (`patch`)
- https://metacpan.org/release/OALDERS/libwww-perl-6.83/changes (`release-notes`)
- https://github.com/libwww-perl/libwww-perl/pull/512 (`issue-tracking`)
- https://github.com/libwww-perl/libwww-perl/pull/284 (`related`)
- http://www.openwall.com/lists/oss-security/2026/05/12/7

Affected packages
- `perlPackages.LWP` (6.72@nixos-25.11, 6.72@nixos-unstable)
- `perl5Packages.LWP` (6.72@nixos-unstable)
- `perl538Packages.LWP` (6.72@nixos-25.11)
- `perl540Packages.LWP` (6.72@nixos-25.11)
- `perlPackages.libwwwperl` (6.72@nixos-25.11, 6.72@nixos-unstable)
- `perl5Packages.libwwwperl` (6.72@nixos-unstable)
- `perlPackages.LWPUserAgent` (6.72@nixos-25.11, 6.72@nixos-unstable)
- `perl538Packages.libwwwperl` (6.72@nixos-25.11)
- `perl540Packages.libwwwperl` (6.72@nixos-25.11)
- `perl5Packages.LWPUserAgent` (6.72@nixos-unstable)
- `perl538Packages.LWPUserAgent` (6.72@nixos-25.11)
- `perl540Packages.LWPUserAgent` (6.72@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519709
