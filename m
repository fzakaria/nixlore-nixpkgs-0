From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hex runs commands from a server-supplied URL when opening the browser on Windows
Date: Tue, 08 Dec 2026 13:55:59 +0000
Message-ID: <599261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599261
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3787)

## [CVE-2026-141260](https://tracker.security.nixos.org/suggestions/by-id/86700) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141260))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Hex runs commands from a server-supplied URL when opening the browser on Windows**
Improper Neutralization of Special Elements used in an OS Command ('OS Command Injection') vulnerability in Hex allows a Hex API server to run commands on a Windows client.

Hex.Utils.system_open/1 opens a file or URL with the system's default handler. On Windows, and under WSL when xdg-open isn't installed, it runs cmd /c start "" Path with every character cmd acts on, % included, prefixed with a caret. cmd expands %NAME:search=replace% before it processes carets, so in ^%OS:T=^% the caret before the closing % is the replacement text. With OS set to Windows_NT, the expansion ends in a caret, which cancels the caret in front of the next escaped character. A URL such as https://example.test/?k=%OS:T=%&mkdir,injected_dir reaches cmd with an unescaped &, and the text after it runs as a command. A comma separates the command's arguments, so the URL needs no whitespace.

Two callers pass Hex.Utils.system_open/1 a URL from an API response after checking that its scheme is http or https:

* Fetching dependencies from an organization that requires the session to authenticate again opens the verification_uri of the organization authorization response (since 2.6.0).
* mix hex.publish opens the approval URL of a release that waits for approval (since 2.7.0).

The same expansion places the value of any environment variable in the URL that the browser opens, for example with %NAME:zzzz=%.

This issue affects hex: from 2.6.0 before 2.8.0.

### References

- [EEF CNA record for CVE-2026-141260](https://cna.erlef.org/cves/CVE-2026-141260.html) (`related`)
- [OSV record EEF-CVE-2026-141260](https://osv.dev/vulnerability/EEF-CVE-2026-141260) (`related`)
- [Hex runs commands from a server-supplied URL when opening the browser on Windows](https://github.com/hexpm/hex/security/advisories/GHSA-32v6-xv6r-7w2f) (`related`, `vendor-advisory`)
- [Fix commit 495910d in hexpm/hex](https://github.com/hexpm/hex/commit/495910d9b1552d191690d0e603756e1a26f09687) (`patch`)
- [Introducing commit 5478328 in hexpm/hex](https://github.com/hexpm/hex/commit/5478328a7615462e60860d8c718a101a08fac22c) (`related`)

## Affected packages

- `beam27Packages.hex` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.hex+in%3Atitle))
  - 2.7.0@master
  - 2.5.4@release-26.05
  - 2.7.0@release-26.11
- `beam28Packages.hex` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.hex+in%3Atitle))
  - 2.7.0@master
  - 2.5.4@release-26.05
  - 2.7.0@release-26.11
- `beam29Packages.hex` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.hex+in%3Atitle))
  - 2.7.0@master
  - 2.5.4@release-26.05
  - 2.7.0@release-26.11
- `beamMinimal27Packages.hex` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal27Packages.hex+in%3Atitle))
  - 2.7.0@master
  - 2.5.4@release-26.05
  - 2.7.0@release-26.11
- `beamMinimal28Packages.hex` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal28Packages.hex+in%3Atitle))
  - 2.7.0@master
  - 2.5.4@release-26.05
  - 2.7.0@release-26.11
- `beamMinimal29Packages.hex` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal29Packages.hex+in%3Atitle))
  - 2.7.0@master
  - 2.5.4@release-26.05
  - 2.7.0@release-26.11

## Affected package maintainers

@ankhers, @ericbmerritt, @yurrriq, @happysalada, @DianaOlympos, @gleber, @adamcstephens

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599261
