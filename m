From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: permessage-deflate-ruby: Memory exhaustion triggered by message decompression
Date: Tue, 01 Dec 2026 20:54:29 +0000
Message-ID: <596272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596272
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3754)

## [CVE-2026-140011](https://tracker.security.nixos.org/suggestions/by-id/82196) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140011))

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

**permessage-deflate-ruby: Memory exhaustion triggered by message decompression**
permessage-deflate-ruby provides the per-message DEFLATE compression extension for WebSocket connections. Prior to permessage_deflate 0.2.0, websocket-extensions 0.2.0, and websocket-driver 0.9.0, an unauthenticated remote WebSocket client can send a highly compressible message that expands to a much larger size because websocket-driver's :max_length option is checked only after permessage-deflate fully inflates the message. The extension can therefore allocate memory far beyond the wire size and configured message limit, causing memory exhaustion; the coordinated fix enforces :max_length while consuming zlib output and forwards the option through websocket-extensions and websocket-driver. This issue is fixed in permessage_deflate 0.2.0, websocket-extensions 0.2.0, and websocket-driver 0.9.0.

### References

- [https://github.com/faye/permessage-deflate-ruby/security/advisories/GHSA-5qm2-87xf-x3ff](https://github.com/faye/permessage-deflate-ruby/security/advisories/GHSA-5qm2-87xf-x3ff) (`x_refsource_CONFIRM`)
- [https://github.com/faye/websocket-driver-ruby/commit/31188c15cfbbb684f0dbd65192d95da14a6e9070](https://github.com/faye/websocket-driver-ruby/commit/31188c15cfbbb684f0dbd65192d95da14a6e9070) (`x_refsource_MISC`)
- [https://github.com/faye/permessage-deflate-ruby/commit/83539816ae34c6d9724e94f6390ea9dc06dc7b13](https://github.com/faye/permessage-deflate-ruby/commit/83539816ae34c6d9724e94f6390ea9dc06dc7b13) (`x_refsource_MISC`)
- [https://github.com/faye/websocket-extensions-ruby/commit/634bb92a77388e4fc0c73a9e541d36c473fb5d82](https://github.com/faye/websocket-extensions-ruby/commit/634bb92a77388e4fc0c73a9e541d36c473fb5d82) (`x_refsource_MISC`)

## Affected packages

- `rubyPackages.websocket-driver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.websocket-driver+in%3Atitle))
  - 0.8.0@master
  - 0.8.0@release-26.05
  - 0.8.0@release-26.11
- `rubyPackages.websocket-extensions` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.websocket-extensions+in%3Atitle))
  - 0.1.5@master
  - 0.1.5@release-26.05
  - 0.1.5@release-26.11
- `rubyPackages_3_3.websocket-driver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.websocket-driver+in%3Atitle))
  - 0.8.0@release-26.05
- `rubyPackages_3_4.websocket-driver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.websocket-driver+in%3Atitle))
  - 0.8.0@master
  - 0.8.0@release-26.05
  - 0.8.0@release-26.11
- `rubyPackages_4_0.websocket-driver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.websocket-driver+in%3Atitle))
  - 0.8.0@master
  - 0.8.0@release-26.05
  - 0.8.0@release-26.11
- `rubyPackages_3_3.websocket-extensions` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.websocket-extensions+in%3Atitle))
  - 0.1.5@release-26.05
- `rubyPackages_3_4.websocket-extensions` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.websocket-extensions+in%3Atitle))
  - 0.1.5@master
  - 0.1.5@release-26.05
  - 0.1.5@release-26.11
- `rubyPackages_4_0.websocket-extensions` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.websocket-extensions+in%3Atitle))
  - 0.1.5@master
  - 0.1.5@release-26.05
  - 0.1.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596272
