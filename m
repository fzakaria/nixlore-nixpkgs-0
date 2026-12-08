From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imgproxy source-address guard permits CGNAT addresses
Date: Tue, 08 Dec 2026 14:00:16 +0000
Message-ID: <599273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599273
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3798)

## [CVE-2026-115582](https://tracker.security.nixos.org/suggestions/by-id/87387) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115582))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**imgproxy source-address guard permits CGNAT addresses**
imgproxy is a server for resizing, processing, and converting images. From 3.15.0 to 3.31.4 and prior to 4.0.12 on the 4.x release line, when IMGPROXY_ALLOW_PRIVATE_SOURCE_ADDRESSES is false, an attacker who can select an HTTP or HTTPS source-image URL can cause requests to reachable addresses in 100.64.0.0/10. VerifySourceNetwork relies on net.IP.IsPrivate(), which does not classify the CGNAT shared address range as private, allowing the connection attempt despite the private-source policy. The established impact is a server-side request forgery boundary bypass; access to a particular metadata service, disclosure of non-image responses, host compromise, and cross-tenant impact are not established. The issue is fixed in the 4.x release line starting with version 4.0.12.

### References

- [https://github.com/imgproxy/imgproxy/pull/1703](https://github.com/imgproxy/imgproxy/pull/1703) (`x_refsource_MISC`)
- [https://github.com/imgproxy/imgproxy/releases/tag/v4.0.12](https://github.com/imgproxy/imgproxy/releases/tag/v4.0.12) (`x_refsource_MISC`)
- [https://github.com/imgproxy/imgproxy/security/advisories/GHSA-8w7m-q6hg-mfqm](https://github.com/imgproxy/imgproxy/security/advisories/GHSA-8w7m-q6hg-mfqm) (`x_refsource_CONFIRM`)
- [https://github.com/imgproxy/imgproxy/commit/0a5218f5f370093d0d841b45cd23622667153b38](https://github.com/imgproxy/imgproxy/commit/0a5218f5f370093d0d841b45cd23622667153b38) (`x_refsource_MISC`)
- [https://github.com/imgproxy/imgproxy/commit/1a9768a2c682e88820064aa3d9a05ea234ff3cc4](https://github.com/imgproxy/imgproxy/commit/1a9768a2c682e88820064aa3d9a05ea234ff3cc4) (`x_refsource_MISC`)

## Affected packages

- `imgproxy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imgproxy+in%3Atitle))
  - 3.31.3@master
  - 3.31.3@release-26.05
  - 3.31.3@release-26.11

## Affected package maintainers

@paluh

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599273
