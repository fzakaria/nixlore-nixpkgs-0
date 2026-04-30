From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plack::Middleware::XSendfile versions through 1.0053 for Perl can allow client-controlled path rewriting
Date: Thu, 30 Apr 2026 07:46:11 +0000
Message-ID: <514987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514987
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7381](https://nvd.nist.gov/vuln/detail/CVE-2026-7381)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1291)

## Description

Plack::Middleware::XSendfile versions through 1.0053 for Perl can allow client-controlled path rewriting.

Plack::Middleware::XSendfile allows the variation setting (sendfile type) to be set by the client via the X-Sendfile-Type header, if it is not considered in the middleware constructor or the Plack environment.

A malicious client can set the X-Sendfile-Type header to "X-Accel-Redirect" to services running behind nginx reverse proxies, and then set the X-Accel-Mapping to map the path to an arbitrary file on the server.

Since 1.0053, Plack::Middleware::XSendfile is deprecated and will be removed from future releases of Plack.

This is similar to CVE-2025-61780 for Rack::Sendfile, although Plack::Middleware::XSendfile has some mitigations that disallow regular expressions to be used in the mapping, and only apply the mapping for the "X-Accel-Redirect" type.

## References

- https://metacpan.org/release/MIYAGAWA/Plack-1.0053/changes (`release-notes`)
- https://metacpan.org/release/MIYAGAWA/Plack-1.0053/view/lib/Plack/Middleware/XSendfile.pm#DEPRECATION-NOTICE (`technical-description`)

Affected packages
- `perlPackages.Plack` (1.0050@nixos-25.11, 1.0050@nixos-unstable)
- `perl5Packages.Plack` (1.0050@nixos-unstable)
- `perl538Packages.Plack` (1.0050@nixos-25.11)
- `perl540Packages.Plack` (1.0050@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514987
