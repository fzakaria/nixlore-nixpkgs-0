From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SiYuan Desktop Notification XSS Leads to Electron RCE
Date: Mon, 27 Apr 2026 08:37:21 +0000
Message-ID: <513927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513927
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41421](https://nvd.nist.gov/vuln/detail/CVE-2026-41421)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1273)
- affected package maintainers: cc @L-Trump, @TomaSajt

## Description

SiYuan is an open-source personal knowledge management system. Prior to 3.6.5, SiYuan desktop renders notification messages as raw HTML inside an Electron renderer. The notification route POST /api/notification/pushMsg accepts a user-controlled msg value, forwards it through the backend broadcast layer, and the frontend inserts it into the DOM with insertAdjacentHTML(...) at message.ts. On desktop builds, this is not limited to ordinary XSS. Electron windows are created with nodeIntegration: true, contextIsolation: false, and webSecurity: false at main.js. As a result, JavaScript executed from the notification sink can directly access Node APIs and escalate to desktop code execution. This vulnerability is fixed in 3.6.5.

## References

- [https://github.com/siyuan-note/siyuan/security/advisories/GHSA-grjj-6f6g-cq8q](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-grjj-6f6g-cq8q) (`x_refsource_CONFIRM`)

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `siyuan` (3.6.2@nixos-25.11, 3.6.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513927
