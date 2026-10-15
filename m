From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JupyterLab: Command link trust prompt in JupyterLab can trust a document other than the one clicked
Date: Thu, 15 Oct 2026 07:01:30 +0000
Message-ID: <574299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574299
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3030)

## [CVE-2026-102832](https://tracker.security.nixos.org/suggestions/by-id/53542) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102832))

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**JupyterLab: Command link trust prompt in JupyterLab can trust a document other than the one clicked**
JupyterLab is an extensible environment for interactive and reproducible computing, based on the Jupyter Notebook Architecture. From 4.5.7 until 4.5.11 and 4.6.4, the markdownviewer:trust and notebook:trust command-link handlers use tracker.currentWidget to resolve the current Markdown viewer or notebook when the user answers rather than retaining the document whose command button was clicked. If another document becomes current while the prompt is open and the user chooses Trust, JupyterLab marks the second document trusted while leaving the clicked document untrusted. Later command buttons in the incorrectly trusted document run without a prompt, and trusting a notebook marks all cells trusted, saves unsaved edits, and persists the server signature to disk. Applications that bundle JupyterLab, including affected Notebook and JupyterLite releases, inherit the behavior. This issue is fixed in versions 4.5.11 and 4.6.4.

### References

- [https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-jwrc-gm9j-263p](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-jwrc-gm9j-263p) (`x_refsource_CONFIRM`)
- [https://github.com/jupyterlab/jupyterlab/commit/0fc18ab4ef67e431a8f6560e387193baf786c70a](https://github.com/jupyterlab/jupyterlab/commit/0fc18ab4ef67e431a8f6560e387193baf786c70a) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/b64bc88b8ca034cf158604a5cc48ca9170ea453b](https://github.com/jupyterlab/jupyterlab/commit/b64bc88b8ca034cf158604a5cc48ca9170ea453b) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/f7e5f9803fdf2aaaa0e9bfb9cc73386a8cc5f0b2](https://github.com/jupyterlab/jupyterlab/commit/f7e5f9803fdf2aaaa0e9bfb9cc73386a8cc5f0b2) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.5.11](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.5.11) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.4](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.4) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.notebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.notebook+in%3Atitle+-%3E+in%3Atitle))
  - 7.6.3@master
  - 7.4.4@release-25.11
  - 7.5.6@release-26.05
- `python314Packages.notebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.notebook+in%3Atitle+-%3E+in%3Atitle))
  - 7.6.3@master
  - 7.5.6@release-26.05
- `python312Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
  - 4.4.5@release-25.11
- `python313Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.4@master
  - 4.4.5@release-25.11
  - 4.5.7@release-26.05
- `python314Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.4@master
  - 4.5.7@release-26.05

## Affected package maintainers

@haansn08, @thomasjm, @natsukium, @GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574299
