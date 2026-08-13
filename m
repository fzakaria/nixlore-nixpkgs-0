From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seerr: Path traversal to RCE via /avatarproxy image cache filename from upstream ETag
Date: Thu, 13 Aug 2026 08:08:36 +0000
Message-ID: <552191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552191
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2424)

## [CVE-2026-73291](https://nvd.nist.gov/vuln/detail/CVE-2026-73291)

**7.1 HIGH** | CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:L/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Seerr: Path traversal to RCE via /avatarproxy image cache filename from upstream ETag**
Seerr is an open-source media request and discovery manager for Jellyfin, Plex, and Emby. Prior to version 3.4.0, Seerr's ImageProxy in server/lib/imageproxy.ts uses the upstream ETag and Content-Type response headers to build a cache filename for the unauthenticated GET /avatarproxy/:jellyfinUserId route, allowing a malicious or compromised Jellyfin or Emby server, or a man-in-the-middle attacker on a plaintext media-server connection, to supply traversal sequences that path.join and fs.writeFile normalize outside the cache directory, overwrite /app/dist/index.js or other files, and execute code as the node user after a container restart. This issue is fixed in version 3.4.0.

### References

- [https://github.com/seerr-team/seerr/security/advisories/GHSA-mc6w-69r3-62h8](https://github.com/seerr-team/seerr/security/advisories/GHSA-mc6w-69r3-62h8) (`x_refsource_CONFIRM`)
- [https://github.com/seerr-team/seerr/commit/f484791105bd81bd5404e01410431ee6fe5769c2](https://github.com/seerr-team/seerr/commit/f484791105bd81bd5404e01410431ee6fe5769c2) (`x_refsource_MISC`)
- [https://github.com/seerr-team/seerr/releases/tag/v3.4.0](https://github.com/seerr-team/seerr/releases/tag/v3.4.0) (`x_refsource_MISC`)

### Affected packages

- `seerr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seerr+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.0@nixos-26.05
  - 3.3.0@nixos-unstable
Affected package maintainers: cc @fallenbagel, @camillemndn

### Additional comment
```
Backport needed
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552191
