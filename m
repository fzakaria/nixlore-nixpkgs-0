From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Outline Affected an Arbitrary File Read via Path Traversal in JSON Import
Date: Sun, 15 Feb 2026 15:04:00 +0000
Message-ID: <490703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490703
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25062](https://nvd.nist.gov/vuln/detail/CVE-2026-25062)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0253)
- affected package maintainers: cc @cab404, @xanderio, @yrd, @blitz, @snue

## Description

Outline is a service that allows for collaborative documentation. Prior to 1.4.0, during the JSON import process, the value of attachments[].key from the imported JSON is passed directly to path.join(rootPath, node.key) and then read using fs.readFile without validation. By embedding path traversal sequences such as ../ or absolute paths, an attacker can read arbitrary files on the server and import them as attachments. This vulnerability is fixed in 1.4.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `outline` (1.1.0@nixos-25.11, 1.4.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/outline/outline/security/advisories/GHSA-7r4f-3wjv-83xf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490703
