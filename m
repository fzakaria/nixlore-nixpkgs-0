From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stanza: RCE via pickle deserialization in the lemmatizer
Date: Wed, 04 Nov 2026 08:19:06 +0000
Message-ID: <583085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583085
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3337)

## [CVE-2026-115878](https://tracker.security.nixos.org/suggestions/by-id/66027) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115878))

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

**Stanza: RCE via pickle deserialization in the lemmatizer**
Stanza is a Stanford NLP Python library for tokenization, sentence segmentation, NER, and parsing of many human languages. From 1.14.0 until 1.15.0, loading an attacker-supplied lemmatizer checkpoint can execute arbitrary code because stanza/models/lemma/trainer.py stores pos_dict as gzip-compressed pickle bytes and Trainer.load passes the decompressed stream to unrestricted pickle.loads. The outer torch.load call uses weights_only=True, but the nested bytes are treated as a primitive and are not inspected by that allowlist. The path is reachable during pipeline construction through a caller-influenced lemma_model_path, before inference begins. This issue is fixed in version 1.15.0.

### References

- [https://github.com/stanfordnlp/stanza/security/advisories/GHSA-gh9r-c94j-cmp5](https://github.com/stanfordnlp/stanza/security/advisories/GHSA-gh9r-c94j-cmp5) (`x_refsource_CONFIRM`)
- [https://github.com/stanfordnlp/stanza/pull/1649](https://github.com/stanfordnlp/stanza/pull/1649) (`x_refsource_MISC`)
- [https://github.com/stanfordnlp/stanza/commit/b21e1c9b47b4fccff21d3b0a6c0687a19410c2f0](https://github.com/stanfordnlp/stanza/commit/b21e1c9b47b4fccff21d3b0a6c0687a19410c2f0) (`x_refsource_MISC`)
- [https://github.com/stanfordnlp/stanza/releases/tag/v1.15.0](https://github.com/stanfordnlp/stanza/releases/tag/v1.15.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `python313Packages.stanza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.stanza+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.0@master
  - 1.12.2@release-26.05
- `python314Packages.stanza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.stanza+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.0@master
  - 1.12.2@release-26.05
- `pkgsRocm.python3Packages.stanza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.stanza+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.0@master
  - 1.12.2@release-26.05

## Affected package maintainers

@lennartmueh, @Stebalien

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583085
