From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apprise forwards configured auth headers across cross-origin HTTP redirects
Date: Wed, 15 Jul 2026 07:08:43 +0000
Message-ID: <542123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542123
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2160)

## [CVE-2026-59180](https://nvd.nist.gov/vuln/detail/CVE-2026-59180)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Apprise forwards configured auth headers across cross-origin HTTP redirects**
Apprise is an open source library which allows you to send a notification to almost all of the most popular notification services available. Prior to 1.11.0, Apprise HTTP-based notification plugins and HTTP attachment and config loaders in apprise/attachment/http.py and apprise/config/http.py follow HTTP redirects by default and resend user-configured auth headers and query parameters on the redirected request, allowing a compromised trusted destination or on-path attacker to receive secrets such as Authorization headers, bearer tokens, custom headers, and service keys. This issue is fixed in version 1.11.0.

### References

- [https://github.com/caronc/apprise/security/advisories/GHSA-856c-92hv-3vxx](https://github.com/caronc/apprise/security/advisories/GHSA-856c-92hv-3vxx) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/caronc/apprise/pull/1610](https://github.com/caronc/apprise/pull/1610) (`x_refsource_MISC`)
- [https://github.com/caronc/apprise/commit/68c0aef218055e4586cf4605fd6b56358f5f462d](https://github.com/caronc/apprise/commit/68c0aef218055e4586cf4605fd6b56358f5f462d) (`x_refsource_MISC`)
- [https://github.com/caronc/apprise/releases/tag/v1.11.0](https://github.com/caronc/apprise/releases/tag/v1.11.0) (`x_refsource_MISC`)

### Affected packages

- `apprise` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apprise+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.0@nixos-26.05
  - 1.11.0@nixos-unstable
- `python313Packages.apprise` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.apprise+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.0@nixos-26.05
  - 1.11.0@nixos-unstable
- `python314Packages.apprise` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.apprise+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.0@nixos-26.05
  - 1.11.0@nixos-unstable
Affected package maintainers: cc @getchoo

### Additional comment
```
Needs a backport.
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542123
