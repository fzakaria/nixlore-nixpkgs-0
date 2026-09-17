From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stanza: Zip Slip Path Traversal in Model/Resource Extraction
Date: Thu, 17 Sep 2026 14:30:28 +0000
Message-ID: <564239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564239
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2629)

## [CVE-2026-59974](https://nvd.nist.gov/vuln/detail/CVE-2026-59974)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Stanza: Zip Slip Path Traversal in Model/Resource Extraction**
Stanza is a Stanford NLP Python library for tokenization, sentence segmentation, NER, and parsing of many human languages. Prior to 1.14.0, stanza.resources.common.unzip in stanza/resources/common.py passes downloaded model and resource archives to zipfile.ZipFile.extractall without validating member paths, and the vulnerable extraction path is reachable through stanza.download and stanza.install_corenlp. A malicious archive containing parent-directory traversal entries can write outside the intended model directory, allowing files writable by the Stanza process to be overwritten and potentially enabling code execution through modified shell configuration, SSH authorization data, Python packages, or executable scripts. This issue is fixed in version 1.14.0.

### References

- [https://github.com/stanfordnlp/stanza/security/advisories/GHSA-2fwf-f686-7p34](https://github.com/stanfordnlp/stanza/security/advisories/GHSA-2fwf-f686-7p34) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/stanfordnlp/stanza/commit/a7085e75abdf35f277754dda472bba4e6819bcbb](https://github.com/stanfordnlp/stanza/commit/a7085e75abdf35f277754dda472bba4e6819bcbb) (`x_refsource_MISC`)
- [https://github.com/stanfordnlp/stanza/releases/tag/v1.14.0](https://github.com/stanfordnlp/stanza/releases/tag/v1.14.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.stanza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.stanza+in%3Atitle+-%3E+in%3Atitle))
  - 1.12.2@nixos-26.05
  - 1.13.0@nixos-unstable
- `python314Packages.stanza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.stanza+in%3Atitle+-%3E+in%3Atitle))
  - 1.12.2@nixos-26.05
  - 1.13.0@nixos-unstable
- `pkgsRocm.python3Packages.stanza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.stanza+in%3Atitle+-%3E+in%3Atitle))
  - 1.12.2@nixos-26.05
  - 1.13.0@nixos-unstable
Affected package maintainers: cc @riotbib, @Stebalien

### Additional comment
```
Needs a backport to stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564239
