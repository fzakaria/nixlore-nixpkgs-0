From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JupyterLab: Cross-site scripting (XSS) in JupyterLab via notebook cells pasted from the system clipboard
Date: Wed, 30 Sep 2026 12:23:55 +0000
Message-ID: <568637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568637
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2846)

## [CVE-2026-102831](https://tracker.security.nixos.org/suggestions/by-id/46283) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102831))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**JupyterLab: Cross-site scripting (XSS) in JupyterLab via notebook cells pasted from the system clipboard**
JupyterLab is an extensible environment for interactive and reproducible computing, based on the Jupyter Notebook Architecture. From JupyterLab 4.5.0 until 4.5.11 and 4.6.4, from Notebook 7.5.0 until 7.6.3, and from JupyterLite Core 0.7.0 until 0.8.4, the system clipboard cell-paste path accepts attacker-controlled cell JSON without clearing metadata.trusted. When useSystemClipboardForCells is active and pasteCodeCellsWithoutOutput is disabled, a pasted code cell can mark HTML output as trusted, bypass output sanitization, and execute script in the authenticated JupyterLab origin without executing the cell. Markdown and raw cells are not affected because their output is sanitized. This issue is fixed in JupyterLab 4.5.11 and 4.6.4, Notebook 7.6.3, and JupyterLite Core 0.8.4.

### References

- [https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-6966-vjj6-99xv](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-6966-vjj6-99xv) (`x_refsource_CONFIRM`)
- [https://github.com/jupyterlab/jupyterlab/commit/1a10a7da5ff655849b21581c2633b46483ae0be9](https://github.com/jupyterlab/jupyterlab/commit/1a10a7da5ff655849b21581c2633b46483ae0be9) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/7f9f29e29e0c83fb17b0f11da57d06b3c6a40d96](https://github.com/jupyterlab/jupyterlab/commit/7f9f29e29e0c83fb17b0f11da57d06b3c6a40d96) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/cf6e89a8d315c4134cefa50c220bca296da466a7](https://github.com/jupyterlab/jupyterlab/commit/cf6e89a8d315c4134cefa50c220bca296da466a7) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.5.11](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.5.11) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.4](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.4) (`x_refsource_MISC`)

## Affected packages

- `jupyterlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jupyterlite+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.notebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.notebook+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.notebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.notebook+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.jupyterlite-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.jupyterlite-core+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.jupyterlite-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.jupyterlite-core+in%3Atitle+-%3E+in%3Atitle))

## Affected package maintainers

@thomasjm, @phanirithvij, @Prince213, @GaetanLepage, @natsukium, @eljamm, @haansn08, @ethancedwards8

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568637
