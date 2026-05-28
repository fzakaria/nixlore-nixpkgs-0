From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibVNCClient Tight Gradient decoding allows malicious server-triggered heap/stack OOB writes
Date: Thu, 28 May 2026 18:10:04 +0000
Message-ID: <525291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525291
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44988](https://nvd.nist.gov/vuln/detail/CVE-2026-44988)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1755)
- affected package maintainers: cc @7c6f434c

## Description

LibVNCClient is a library for easy implementation of a VNC client. In 0.9.15 and earlier, LibVNCClient's Tight encoding decoder uses fixed-size 2048-pixel scratch buffers for the Gradient filter, but it does not reject Tight rectangles whose width is larger than 2048 pixels. A malicious VNC server can send a crafted FramebufferUpdate rectangle using Tight encoding with NoZlib | ExplicitFilter and the Gradient filter. When a LibVNCClient-based client connects, the client processes the server-controlled rectangle width and writes beyond fixed-size Gradient buffers. This vulnerability is fixed with commit 5b270544b85233668b98161323297d418a8f5fd1.

## References

- [https://github.com/LibVNC/libvncserver/security/advisories/GHSA-jcc5-8wj4-7c58](https://github.com/LibVNC/libvncserver/security/advisories/GHSA-jcc5-8wj4-7c58) (`x_refsource_CONFIRM`)
- [https://github.com/LibVNC/libvncserver/commit/5b270544b85233668b98161323297d418a8f5fd1](https://github.com/LibVNC/libvncserver/commit/5b270544b85233668b98161323297d418a8f5fd1) (`x_refsource_MISC`)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

Affected packages
- `libvncserver` (0.9.15@nixos-25.11, 0.9.15@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525291
