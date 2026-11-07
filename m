From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Urwid: handle_short_request() crashes on non-ASCII POST body (UnicodeEncodeError DoS)
Date: Sat, 07 Nov 2026 11:58:01 +0000
Message-ID: <584436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584436
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3394)

## [CVE-2026-103022](https://tracker.security.nixos.org/suggestions/by-id/67464) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-103022))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Urwid: handle_short_request() crashes on non-ASCII POST body (UnicodeEncodeError DoS)**
Urwid is a console user interface library for Python. Prior to 4.0.7, handle_short_request() in urwid/display/web.py performs unguarded character encoding on POST input and unguarded UTF-8 decoding on polling update socket output. A remote attacker who obtains a valid X-Urwid-ID session token can submit non-ASCII POST data that raises UnicodeEncodeError, while non-UTF-8 polling output raises UnicodeDecodeError, causing the CGI handler to return an error and terminate request processing. The POST exception path also leaves an opened file descriptor unclosed for the CGI process lifetime, so repeated requests can cause denial of service for the web display interface. This issue is fixed in version 4.0.7.

### References

- [https://github.com/urwid/urwid/security/advisories/GHSA-cp25-j9x5-p5xm](https://github.com/urwid/urwid/security/advisories/GHSA-cp25-j9x5-p5xm) (`x_refsource_CONFIRM`)
- [https://github.com/urwid/urwid/pull/1201](https://github.com/urwid/urwid/pull/1201) (`x_refsource_MISC`)
- [https://github.com/urwid/urwid/commit/b79d9a96843a6f5950bb2bfab5d059bdc61c538b](https://github.com/urwid/urwid/commit/b79d9a96843a6f5950bb2bfab5d059bdc61c538b) (`x_refsource_MISC`)
- [https://github.com/urwid/urwid/releases/tag/4.0.7](https://github.com/urwid/urwid/releases/tag/4.0.7) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `python313Packages.urwid` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.urwid+in%3Atitle))
  - 4.0.11@master
  - 3.0.5@release-26.05
- `python314Packages.urwid` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.urwid+in%3Atitle))
  - 4.0.11@master
  - 3.0.5@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584436
