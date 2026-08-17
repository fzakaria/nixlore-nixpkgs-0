From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl packages.NetOAuth: security issues < 0.32
Date: Mon, 17 Aug 2026 10:06:37 +0000
Message-ID: <553595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553595
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2445)

## [CVE-2026-72887](https://nvd.nist.gov/vuln/detail/CVE-2026-72887)

**Net::OAuth::Client versions before 0.32 for Perl allow the service provider to silently downgrade OAuth 1.0a to OAuth 1.0 in get_request_token**
Net::OAuth::Client versions before 0.32 for Perl allow the service provider to silently downgrade OAuth 1.0a to OAuth 1.0 in get_request_token.

Passing a callback to the constructor selects OAuth 1.0a. get_request_token then revokes that choice when the request token response omits oauth_callback_confirmed, with no exception, no warning and no option to require 1.0a. The access token request is built from the OAuth 1.0 message class, which has no verifier parameter, so oauth_verifier is dropped from the request even when get_access_token was passed one.

oauth_verifier is the binding that OAuth 1.0a added between the authorization step and the token exchange. An application that asked for 1.0a and gets 1.0 is open to OAuth 1.0 session fixation, where an attacker obtains a request token, has the victim authorize it, and then completes the exchange themselves, linking the victim's provider account to a session the attacker controls. No attacker action sets up the downgrade: a provider that does not confirm the callback is enough.

### References

- https://github.com/vurtdev/Net-OAuth/security/advisories/GHSA-jh72-4qq2-8j6g (`vendor-advisory`)
- https://metacpan.org/release/RRWO/Net-OAuth-0.32/changes (`release-notes`)
- https://github.com/vurtdev/Net-OAuth/commit/fd505dac1988723ed96721657663f2e4ac731644.patch (`patch`)
- https://datatracker.ietf.org/doc/html/rfc5849#section-2.1 (`technical-description`)
- https://datatracker.ietf.org/doc/html/rfc5849#section-2.3 (`technical-description`)
- http://www.openwall.com/lists/oss-security/2026/08/16/3

### Affected packages

- `perlPackages.NetOAuth` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.NetOAuth+in%3Atitle+-%3E+in%3Atitle))
  - 0.28@nixos-26.05
  - 0.28@nixos-unstable
- `perl5Packages.NetOAuth` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.NetOAuth+in%3Atitle+-%3E+in%3Atitle))
  - 0.28@nixos-26.05
  - 0.28@nixos-unstable

## [CVE-2026-72888](https://nvd.nist.gov/vuln/detail/CVE-2026-72888)

**Net::OAuth versions before 0.32 for Perl allow memory exhaustion via unbounded caching of failed module loads in smart_require**
Net::OAuth versions before 0.32 for Perl allow memory exhaustion via unbounded caching of failed module loads in smart_require.

smart_require stores results in a process-global hash with no bound and no eviction, and keeps an entry for every class name it is asked about, including names that failed to load, because the return value of the failed eval is stored before the error is checked. The key comes off the wire on the server side: _signature_method_class builds the class name from the signature_method parameter of the incoming message, and verify resolves it before any signature is checked.

A remote client chooses both how many entries are created and how long each key is. In a persistent server the hash grows for the life of the worker process until it exhausts memory. Header size limits bound the key length on the Authorization header path, but not on a POST body.

### References

- https://github.com/vurtdev/Net-OAuth/security/advisories/GHSA-m2cv-cq5x-47ph (`vendor-advisory`)
- https://github.com/vurtdev/Net-OAuth/commit/ee713fc96263c70b3b9a5280612618b474576f8f.patch (`patch`)
- https://metacpan.org/release/RRWO/Net-OAuth-0.32/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/08/16/4

### Affected packages

- `perlPackages.NetOAuth` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.NetOAuth+in%3Atitle+-%3E+in%3Atitle))
  - 0.28@nixos-26.05
  - 0.28@nixos-unstable
- `perl5Packages.NetOAuth` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.NetOAuth+in%3Atitle+-%3E+in%3Atitle))
  - 0.28@nixos-26.05
  - 0.28@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553595
