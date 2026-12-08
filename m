From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improper Limitation of a Pathname to a Restricted Directory in Jirafeau
Date: Tue, 08 Dec 2026 14:15:06 +0000
Message-ID: <599331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599331
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3849)

## [CVE-2026-144503](https://tracker.security.nixos.org/suggestions/by-id/84628) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144503))

**6.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Improper Limitation of a Pathname to a Restricted Directory in Jirafeau**
Jirafeau 4.7.1 allows an unauthenticated attacker to abuse the asynchronous upload workflow to write attacker-controlled data outside the intended VAR_ASYNC directory and finalize it as a real Jirafeau file/link object. The resulting public link is immediately considered expired because of degraded metadata. The administrative cleanup skips it because the link has an empty time value. To fix this, Jirafeau now validates upload references and the corresponding files before opening. Jirafeau now also an empty time value stored in a reference now invalidates this file and marks it for deletion.

### References

- https://gitlab.com/jirafeau/Jirafeau/-/work_items/51
- https://gitlab.com/jirafeau/Jirafeau/-/commit/b93cd7c8b3921d4d337d576de483c5f02d58c079

## Affected packages

- `jirafeau` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jirafeau+in%3Atitle))
  - 4.7.2@master
  - 4.7.2@release-26.05
  - 4.7.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599331
