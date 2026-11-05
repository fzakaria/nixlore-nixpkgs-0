From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: h2o: buffer overflow when using the %{error}x log directive
Date: Thu, 05 Nov 2026 18:38:21 +0000
Message-ID: <583725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583725
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3350)

## [CVE-2026-55368](https://tracker.security.nixos.org/suggestions/by-id/66188) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55368))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**h2o: buffer overflow when using the %{error}x log directive**
h2o is an HTTP server with support for HTTP/1.x, HTTP/2 and HTTP/3. Prior to commit 48b7ae12107fd2b118e4641da49599e9aac8edd8, H2O's access-log formatter could write past its log-line buffer when an affected custom access-log format was configured. The allocation errors affected %{error}x, %q when the query string was empty, and numeric elements whose temporary terminating NUL reached the end of the buffer. A matching request could crash the server, while the effect of the one-byte NUL overwrite beyond a crash was not established. This vulnerability is fixed with commit 48b7ae12107fd2b118e4641da49599e9aac8edd8.

### References

- [https://github.com/h2o/h2o/security/advisories/GHSA-m998-r5ww-rqjf](https://github.com/h2o/h2o/security/advisories/GHSA-m998-r5ww-rqjf) (`x_refsource_CONFIRM`)
- [https://github.com/h2o/h2o/pull/3757](https://github.com/h2o/h2o/pull/3757) (`x_refsource_MISC`)
- [https://github.com/h2o/h2o/commit/48b7ae12107fd2b118e4641da49599e9aac8edd8](https://github.com/h2o/h2o/commit/48b7ae12107fd2b118e4641da49599e9aac8edd8) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `h2o` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+h2o+in%3Atitle))
  - 2.3.0-rolling-2026-10-27@master
  - 2.3.0-rolling-2026-08-04@release-26.05

## Affected package maintainers

@thoughtpolice, @toastal

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583725
