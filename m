From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyterlab: Image viewer in JupyterLab allows XSS when opening malicious image in new browser tab
Date: Thu, 13 Aug 2026 08:08:40 +0000
Message-ID: <552192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552192
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2425)

## [CVE-2026-73415](https://nvd.nist.gov/vuln/detail/CVE-2026-73415)

**7.5 HIGH** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:A/VC:H/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**jupyterlab: Image viewer in JupyterLab allows XSS when opening malicious image in new browser tab**
jupyterlab is an extensible environment for interactive and reproducible computing, based on the Jupyter Notebook Architecture. Prior to 4.5.10 and 4.6.2, in packages/imageviewer/src/widget.ts, JupyterLab's ImageViewer uses URL.createObjectURL for a specially crafted SVG image and revokes the blob URL too early, allowing the image to retain an executable same-origin context when it is opened through the image viewer and then opened in a new browser tab. The resulting cross-site scripting can be used to execute arbitrary code on the JupyterLab server. This issue is fixed in versions 4.5.10 and 4.6.2.

### References

- [https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-gx64-gj6p-pc4c](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-gx64-gj6p-pc4c) (`x_refsource_CONFIRM`)
- [https://github.com/jupyterlab/jupyterlab/pull/19184](https://github.com/jupyterlab/jupyterlab/pull/19184) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/pull/19185](https://github.com/jupyterlab/jupyterlab/pull/19185) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/pull/19186](https://github.com/jupyterlab/jupyterlab/pull/19186) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/9365f020baec5221deaf11535ed554c06637c999](https://github.com/jupyterlab/jupyterlab/commit/9365f020baec5221deaf11535ed554c06637c999) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/be9303f5bcd5308eaeae953c5a3c903046682c2c](https://github.com/jupyterlab/jupyterlab/commit/be9303f5bcd5308eaeae953c5a3c903046682c2c) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/commit/f1beab4a2027af4719d6edc07d52d6cf5a39a432](https://github.com/jupyterlab/jupyterlab/commit/f1beab4a2027af4719d6edc07d52d6cf5a39a432) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.5.10](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.5.10) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.2](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.2) (`x_refsource_MISC`)
- [https://github.com/jupyterlab/jupyterlab/releases/tag/v4.7.0a1](https://github.com/jupyterlab/jupyterlab/releases/tag/v4.7.0a1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.7@nixos-26.05
  - 4.5.8@nixos-unstable
- `python314Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.jupyterlab+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.7@nixos-26.05
  - 4.5.8@nixos-unstable
Affected package maintainers: cc @GaetanLepage, @natsukium, @thomasjm

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552192
