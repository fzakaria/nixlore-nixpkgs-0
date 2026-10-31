From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uhttpd vulnerable to HTTP request smuggling via invalid chunk-length state reset
Date: Sat, 31 Oct 2026 11:07:21 +0000
Message-ID: <581371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581371
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3289)

## [CVE-2026-55612](https://tracker.security.nixos.org/suggestions/by-id/64573) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55612))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**uhttpd vulnerable to HTTP request smuggling via invalid chunk-length state reset**
uhttpd is a small HTTP server. In unpatched repository snapshots, `client_poll_post_data()` in `client.c` consumes an invalid chunk-length line, such as a size exceeding INT_MAX, then clears `r->content_length` and `r->transfer_chunked` without draining the remaining body or setting `request.connection_close`. The completion check treats the chunked POST as finished and the keep-alive parser returns to `CLIENT_STATE_INIT`. Attacker-controlled body bytes aligned as a complete HTTP request are then parsed and processed as another request on the same connection, causing HTTP request smuggling and request-boundary desynchronization. Commits b78f518478794e16ba3568fc1258e40bf3e8eb3b and 34460b8211d676ef1b9f40d6b775c5e112933690 patch the issue.

### References

- [https://github.com/openwrt/uhttpd/security/advisories/GHSA-p55c-rmhc-qfm5](https://github.com/openwrt/uhttpd/security/advisories/GHSA-p55c-rmhc-qfm5) (`x_refsource_CONFIRM`)
- [https://github.com/openwrt/uhttpd/commit/34460b8211d676ef1b9f40d6b775c5e112933690](https://github.com/openwrt/uhttpd/commit/34460b8211d676ef1b9f40d6b775c5e112933690) (`x_refsource_MISC`)
- [https://github.com/openwrt/uhttpd/commit/b78f518478794e16ba3568fc1258e40bf3e8eb3b](https://github.com/openwrt/uhttpd/commit/b78f518478794e16ba3568fc1258e40bf3e8eb3b) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `uhttpd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+uhttpd+in%3Atitle+-%3E+in%3Atitle))
  - 0-unstable-2026-10-10@master
  - 0-unstable-2025-12-24@release-26.05

## Affected package maintainers

@haylinmoore

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581371
