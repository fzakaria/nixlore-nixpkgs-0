From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenObserve: Empty external password allows authentication bypass
Date: Wed, 11 Nov 2026 13:14:27 +0000
Message-ID: <586713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586713
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3439)

## [CVE-2026-126065](https://tracker.security.nixos.org/suggestions/by-id/69198) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-126065))

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**OpenObserve: Empty external password allows authentication bypass**
OpenObserve is a cloud-native observability platform. Prior to 1.1.0, the shared authentication validator in src/api/common/src/auth/validator.rs accepts an empty or whitespace-only HTTP Basic password for an account whose password_ext value is missing or empty. SSO-provisioned and migration-created users can have this state, allowing an unauthenticated attacker who knows an affected user's email address and organization to authenticate on protected non-ingestion API routes with the victim's role and permissions. A compromised privileged account can expose or modify telemetry, alerts, streams, users, and security configuration. An account with search permission can submit a DataFusion COPY ... TO statement through the search API to create or overwrite attacker-controlled files at service-process-writable locations, creating a conditional escalation to pre-authentication remote code execution. This issue is fixed in version 1.1.0.

### References

- [https://github.com/openobserve/openobserve/security/advisories/GHSA-7w4v-2c9r-q94v](https://github.com/openobserve/openobserve/security/advisories/GHSA-7w4v-2c9r-q94v) (`x_refsource_CONFIRM`)
- [https://github.com/openobserve/openobserve/pull/15054](https://github.com/openobserve/openobserve/pull/15054) (`x_refsource_MISC`)
- [https://github.com/openobserve/openobserve/commit/46678ea8daba94c3904286471794f80c5a74ecea](https://github.com/openobserve/openobserve/commit/46678ea8daba94c3904286471794f80c5a74ecea) (`x_refsource_MISC`)
- [https://github.com/openobserve/openobserve/commit/dc5c657002d97e9e29726cefcadec49cae755e1a](https://github.com/openobserve/openobserve/commit/dc5c657002d97e9e29726cefcadec49cae755e1a) (`x_refsource_MISC`)
- [https://github.com/openobserve/openobserve/releases/tag/v1.1.0](https://github.com/openobserve/openobserve/releases/tag/v1.1.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `openobserve` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openobserve+in%3Atitle))
  - 1.1.2@master
  - 0.91.1@release-26.05

## Affected package maintainers

@kashw2, @happysalada, @EpicEric

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586713
