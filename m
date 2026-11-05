From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: h2o: heap exhaustion using capsules
Date: Thu, 05 Nov 2026 18:38:24 +0000
Message-ID: <583726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583726
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3351)

## [CVE-2026-55367](https://tracker.security.nixos.org/suggestions/by-id/66189) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55367))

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

**h2o: heap exhaustion using capsules**
h2o is an HTTP server with support for HTTP/1.x, HTTP/2 and HTTP/3. Prior to commit 4212ce114506a073505fd389db16ad2ba4e582a0, a client could send an incomplete CONNECT-UDP Capsule with an excessively large declared length, causing H2O to keep buffering received bytes without a per-Capsule limit while waiting for the remainder. Deployments that enabled proxy.connect-udp and accepted CONNECT-UDP requests could exhaust server memory and lose availability. This vulnerability is fixed with commit 4212ce114506a073505fd389db16ad2ba4e582a0.

### References

- [https://github.com/h2o/h2o/security/advisories/GHSA-q342-qp8v-p44c](https://github.com/h2o/h2o/security/advisories/GHSA-q342-qp8v-p44c) (`x_refsource_CONFIRM`)
- [https://github.com/h2o/h2o/pull/3754](https://github.com/h2o/h2o/pull/3754) (`x_refsource_MISC`)
- [https://github.com/h2o/h2o/commit/4212ce114506a073505fd389db16ad2ba4e582a0](https://github.com/h2o/h2o/commit/4212ce114506a073505fd389db16ad2ba4e582a0) (`x_refsource_MISC`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583726
