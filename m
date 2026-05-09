From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate is Vulnerable to Authenticated SSRF via Project Backup Import bypassing validate_repo_url
Date: Sat, 09 May 2026 10:10:36 +0000
Message-ID: <518343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518343
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41654](https://nvd.nist.gov/vuln/detail/CVE-2026-41654)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1443)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. Prior to version 5.17.1, an authenticated user with project.add permission (default on hosted Weblate SaaS and for any user holding an active billing/trial plan) can import a crafted project backup ZIP whose components/<name>.json contains an attacker-chosen repo URL pointing at a private address (e.g. http://127.0.0.1:9999/) or using a non-allow-listed scheme (e.g. file://, git://). Weblate persists the component via Component.objects.bulk_create([component])[0], which bypasses Django's full_clean() and therefore never runs the validate_repo_url validator. The URL is subsequently written verbatim into .git/config by configure_repo(pull=False). This issue has been patched in version 5.17.1.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-cwcx-382v-8m9g](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-cwcx-382v-8m9g) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/19061](https://github.com/WeblateOrg/weblate/pull/19061) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/pull/19062](https://github.com/WeblateOrg/weblate/pull/19062) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/commit/e1eff1f517c1ee315d69581910baaabb724e5ef0](https://github.com/WeblateOrg/weblate/commit/e1eff1f517c1ee315d69581910baaabb724e5ef0) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/commit/e4b67a76d95d5165ecb9937f7485fd79223b7f14](https://github.com/WeblateOrg/weblate/commit/e4b67a76d95d5165ecb9937f7485fd79223b7f14) (`x_refsource_MISC`)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.17@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518343
