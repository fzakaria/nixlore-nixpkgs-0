From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tornado: Urlencoded body parsing omits max_num_fields, so one request can stall the event loop
Date: Tue, 01 Sep 2026 14:02:11 +0000
Message-ID: <558816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558816
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2466)

## [CVE-2026-82397](https://nvd.nist.gov/vuln/detail/CVE-2026-82397)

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

**Tornado: Urlencoded body parsing omits max_num_fields, so one request can stall the event loop**
Tornado is a Python web framework and asynchronous networking library. Prior to 6.5.8, Tornado parses application/x-www-form-urlencoded request bodies with urllib.parse.parse_qs in tornado/escape.py without passing max_num_fields. RequestHandler._execute in tornado/web.py parses the body before handler dispatch through HTTPServerRequest._parse_body and parse_body_arguments in tornado/httputil.py, so an unauthenticated request body containing millions of separator-delimited fields can synchronously stall the single-threaded event loop and delay every connection. The body is bounded only by max_buffer_size, which defaults to 104857600 bytes. This issue is fixed in version 6.5.8.

### References

- [https://github.com/tornadoweb/tornado/security/advisories/GHSA-mpf4-983q-p7j4](https://github.com/tornadoweb/tornado/security/advisories/GHSA-mpf4-983q-p7j4) (`x_refsource_CONFIRM`)
- [https://github.com/tornadoweb/tornado/pull/3704](https://github.com/tornadoweb/tornado/pull/3704) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/commit/8d6363ed7b69d5f0da806efe34d256627a2191de](https://github.com/tornadoweb/tornado/commit/8d6363ed7b69d5f0da806efe34d256627a2191de) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/releases/tag/v6.5.8](https://github.com/tornadoweb/tornado/releases/tag/v6.5.8) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable
- `python314Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558816
