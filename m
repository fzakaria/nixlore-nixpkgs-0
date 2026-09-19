From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parseable: Unauthenticated Denial of Service via panic in Kinesis header parsing middleware
Date: Sat, 19 Sep 2026 10:48:43 +0000
Message-ID: <564883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564883
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2678)

## [CVE-2026-32641](https://nvd.nist.gov/vuln/detail/CVE-2026-32641)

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

**Parseable: Unauthenticated Denial of Service via panic in Kinesis header parsing middleware**
Parseable is a log analytics platform built for high-volume data ingestion and analysis. Prior to 3.0.0, src/handlers/http/middleware.rs uses unwrap() while parsing the x-amz-firehose-common-attributes header before authentication. A remote unauthenticated attacker can supply non-UTF-8 header data, malformed JSON, or invalid derived header values that trigger a Rust panic and interrupt request handling, allowing repeated requests to deny service or cause container restart loops. This issue is fixed in version 3.0.0.

### References

- [https://github.com/parseablehq/parseable/security/advisories/GHSA-x4q9-j9qh-3rpx](https://github.com/parseablehq/parseable/security/advisories/GHSA-x4q9-j9qh-3rpx) (`x_refsource_CONFIRM`)
- [https://github.com/parseablehq/parseable/pull/1581](https://github.com/parseablehq/parseable/pull/1581) (`x_refsource_MISC`)
- [https://github.com/parseablehq/parseable/commit/6c583081a4161476128f330b9bb71ed7305eecde](https://github.com/parseablehq/parseable/commit/6c583081a4161476128f330b9bb71ed7305eecde) (`x_refsource_MISC`)
- [https://github.com/parseablehq/parseable/releases/tag/v3.0.0](https://github.com/parseablehq/parseable/releases/tag/v3.0.0) (`x_refsource_MISC`)

### Affected packages

- `parseable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+parseable+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @ilyakooo0

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564883
