From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scrapy: Arbitrary Module Import via Referrer-Policy Header in RefererMiddleware
Date: Tue, 06 Oct 2026 13:58:02 +0000
Message-ID: <570885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570885
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2907)

## [CVE-2026-105782](https://tracker.security.nixos.org/suggestions/by-id/48507) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105782))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Scrapy: Arbitrary Module Import via Referrer-Policy Header in RefererMiddleware**
Scrapy is a high-level web crawling and scraping framework for Python. From 1.4.0 until 2.14.2, RefererMiddleware in scrapy/spidermiddlewares/referer.py treated a Referrer-Policy response-header value that resembled a Python import path as a referrer policy class, imported the referenced object, and called it. A malicious website could supply a callable such as sys.exit and terminate a crawler processing the response. This issue is fixed in version 2.14.2.

### References

- [https://github.com/scrapy/scrapy/security/advisories/GHSA-cwxj-rr6w-m6w7](https://github.com/scrapy/scrapy/security/advisories/GHSA-cwxj-rr6w-m6w7) (`x_refsource_CONFIRM`)
- [https://github.com/scrapy/scrapy/commit/945b787a263586cb5803c01c6da57daad8997ae5](https://github.com/scrapy/scrapy/commit/945b787a263586cb5803c01c6da57daad8997ae5) (`x_refsource_MISC`)
- [https://github.com/scrapy/scrapy/commit/b6e5c58ae707a3d4bb491537b5519534050047e0](https://github.com/scrapy/scrapy/commit/b6e5c58ae707a3d4bb491537b5519534050047e0) (`x_refsource_MISC`)
- [https://github.com/scrapy/scrapy/releases/tag/2.14.2](https://github.com/scrapy/scrapy/releases/tag/2.14.2) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `python313Packages.scrapy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.scrapy+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.scrapy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.scrapy+in%3Atitle+-%3E+in%3Atitle))

## Affected package maintainers

@vinnymeller

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570885
