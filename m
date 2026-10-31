From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: croc: Overwrite-confirmation bypass via a crafted "croc-stdin-" filename on receive
Date: Sat, 31 Oct 2026 11:02:16 +0000
Message-ID: <581354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581354
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3273)

## [CVE-2026-119298](https://tracker.security.nixos.org/suggestions/by-id/64307) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119298))

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**croc: Overwrite-confirmation bypass via a crafted "croc-stdin-" filename on receive**
croc is a tool that allows any two computers to simply and securely transfer files and folders. Prior to 11.5.2, the receive-side file-readiness loop in src/croc/croc.go treats any sender-controlled basename beginning with croc-stdin- as a trusted text-transfer artifact even when SendingText is false. This skips askReceiveOverwrite and rename handling for a predictable exact-name collision in the receiver's working directory, allowing a remote sender whose transfer the user accepts to overwrite or truncate a matching regular file through recipientInitializeFile, or to remove and replace a matching destination with an empty file or an in-directory symlink through createEmptyFileAndFinish, without confirmation. The impact is limited to pre-existing names in the croc-stdin- namespace that the sender can predict; other filenames retain the prompt, dotfiles outside that namespace are not reachable, and symlink targets remain confined to the receive directory. This issue is fixed in version 11.5.2.

### References

- [https://github.com/schollz/croc/security/advisories/GHSA-x89h-7h96-v88f](https://github.com/schollz/croc/security/advisories/GHSA-x89h-7h96-v88f) (`x_refsource_CONFIRM`)
- [https://github.com/schollz/croc/pull/1327](https://github.com/schollz/croc/pull/1327) (`x_refsource_MISC`)
- [https://github.com/schollz/croc/commit/25fe49b6f14db99f517e902cfef76299ad0a95a3](https://github.com/schollz/croc/commit/25fe49b6f14db99f517e902cfef76299ad0a95a3) (`x_refsource_MISC`)
- [https://github.com/schollz/croc/releases/tag/v11.5.2](https://github.com/schollz/croc/releases/tag/v11.5.2) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `croc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+croc+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.5@master
  - 10.4.3@release-26.05

## Affected package maintainers

@kaynetik, @ryan4yin, @equirosa

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581354
