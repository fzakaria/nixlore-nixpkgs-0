From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jq: Embedded-NUL Truncation in CLI JSON Input Path Causes Prefix-Only Validation of Malformed Input
Date: Tue, 14 Apr 2026 11:23:37 +0000
Message-ID: <509907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509907
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33948](https://nvd.nist.gov/vuln/detail/CVE-2026-33948)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1086)
- affected package maintainers: cc @ncfavier, @Artturin, @7c6f434c, @06kellyjac

## Description

jq is a command-line JSON processor. Commits before 6374ae0bcdfe33a18eb0ae6db28493b1f34a0a5b contain a vulnerability where CLI input parsing allows validation bypass via embedded NUL bytes. When reading JSON from files or stdin, jq uses strlen() to determine buffer length instead of the actual byte count from fgets(), causing it to truncate input at the first NUL byte and parse only the preceding prefix. This enables an attacker to craft input with a benign JSON prefix before a NUL byte followed by malicious trailing data, where jq validates only the prefix as valid JSON while silently discarding the suffix. Workflows relying on jq to validate untrusted JSON before forwarding it to downstream consumers are susceptible to parser differential attacks, as those consumers may process the full input including the malicious trailing bytes. This issue has been patched by commit 6374ae0bcdfe33a18eb0ae6db28493b1f34a0a5b.

## References

- [https://github.com/jqlang/jq/security/advisories/GHSA-32cx-cvvh-2wj9](https://github.com/jqlang/jq/security/advisories/GHSA-32cx-cvvh-2wj9) (`x_refsource_CONFIRM`)
- [https://github.com/jqlang/jq/commit/6374ae0bcdfe33a18eb0ae6db28493b1f34a0a5b](https://github.com/jqlang/jq/commit/6374ae0bcdfe33a18eb0ae6db28493b1f34a0a5b) (`x_refsource_MISC`)

Affected packages
- `jq` (1.8.1@nixos-25.11, 1.8.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509907
