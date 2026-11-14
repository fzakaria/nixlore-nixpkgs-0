From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.rails-html-sanitizer: security issues < 1.7.2
Date: Sat, 14 Nov 2026 12:34:26 +0000
Message-ID: <588141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588141
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3483)

## [CVE-2026-128068](https://tracker.security.nixos.org/suggestions/by-id/72714) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-128068))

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

**rails-html-sanitizer: Possible regular expression denial of service with certain configurations**
rails-html-sanitizer is responsible for sanitizing HTML fragments in Rails applications. From 1.0.3 through 1.7.1, Rails::HTML::PermitScrubber checks SVG href and xlink:href local references with a pattern whose line-start anchor and whitespace class cause an all-whitespace value to be rescanned from each line start. An attacker who supplies HTML can cause quadratic CPU consumption when an application customizes its allowed tags to include an SVG reference element such as use and permits href or xlink:href. The default allowed tag configuration is not affected. CRuby 3.2 and later uses linear-time regular expression matching for this pattern, while CRuby 3.1 and earlier and JRuby are affected. This issue is fixed in version 1.7.2.

### References

- [https://github.com/rails/rails-html-sanitizer/security/advisories/GHSA-cpgf-5mjf-73p7](https://github.com/rails/rails-html-sanitizer/security/advisories/GHSA-cpgf-5mjf-73p7) (`x_refsource_CONFIRM`)
- [https://github.com/rails/rails-html-sanitizer/commit/f776f963b9d9346271aade9cb903e793fd38e865](https://github.com/rails/rails-html-sanitizer/commit/f776f963b9d9346271aade9cb903e793fd38e865) (`x_refsource_MISC`)
- [https://github.com/rails/rails-html-sanitizer/releases/tag/v1.7.2](https://github.com/rails/rails-html-sanitizer/releases/tag/v1.7.2) (`x_refsource_MISC`)

## [CVE-2026-128069](https://tracker.security.nixos.org/suggestions/by-id/72744) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-128069))

**4.7 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**rails-html-sanitizer: Possible XSS via shared scrubber state in concurrent calls**
rails-html-sanitizer is responsible for sanitizing HTML fragments in Rails applications. Before 1.7.2, the HTML4 and HTML5 variants of Rails::HTML::SafeListSanitizer reuse one Rails::HTML::PermitScrubber across calls and mutate its tags and attributes without synchronization. In a multithreaded process, concurrent sanitize calls using different tags: or attributes: options can interleave and cause one call to use the other call's allowlist. If a permissive call admits a script element or event-handler attribute, output expected to be sanitized under a stricter policy can retain it and cause cross-site scripting when rendered. Applications that are single-threaded, use one identical allowlist everywhere, or provide a separate scrubber: are not affected. This issue is fixed in version 1.7.2.

### References

- [https://github.com/rails/rails-html-sanitizer/security/advisories/GHSA-h7wh-q2qr-458c](https://github.com/rails/rails-html-sanitizer/security/advisories/GHSA-h7wh-q2qr-458c) (`x_refsource_CONFIRM`)
- [https://github.com/rails/rails-html-sanitizer/issues/228](https://github.com/rails/rails-html-sanitizer/issues/228) (`x_refsource_MISC`)
- [https://github.com/rails/rails-html-sanitizer/commit/15f764c3563d5dd9b97ad32eaa7454577ccec4b9](https://github.com/rails/rails-html-sanitizer/commit/15f764c3563d5dd9b97ad32eaa7454577ccec4b9) (`x_refsource_MISC`)
- [https://github.com/rails/rails-html-sanitizer/releases/tag/v1.7.2](https://github.com/rails/rails-html-sanitizer/releases/tag/v1.7.2) (`x_refsource_MISC`)

## Affected packages

- `rubyPackages.rails-html-sanitizer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.rails-html-sanitizer+in%3Atitle))
  - 1.6.2@master
  - 1.6.2@release-26.05
- `rubyPackages_3_3.rails-html-sanitizer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.rails-html-sanitizer+in%3Atitle))
  - 1.6.2@release-26.05
- `rubyPackages_3_4.rails-html-sanitizer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.rails-html-sanitizer+in%3Atitle))
  - 1.6.2@master
  - 1.6.2@release-26.05
- `rubyPackages_4_0.rails-html-sanitizer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.rails-html-sanitizer+in%3Atitle))
  - 1.6.2@master
  - 1.6.2@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588141
