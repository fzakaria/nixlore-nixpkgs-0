From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter Notebook and JupyterLab token theft via stored XSS in help command linker
Date: Thu, 07 May 2026 12:20:01 +0000
Message-ID: <517659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517659
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40171](https://nvd.nist.gov/vuln/detail/CVE-2026-40171)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1423)
- affected package maintainers: cc @GaetanLepage, @thomasjm, @natsukium

## Description

In Jupyter Notebook versions 7.0.0 through 7.5.5, JupyterLab versions 4.5.6 and earlier, and the corresponding @jupyter-notebook/help-extension and @jupyterlab/help-extension packages before 7.5.6 and 4.5.7, a stored cross-site scripting issue in the help command linker can be chained with attacker-controlled notebook content to steal authentication tokens with a single click.

An attacker can craft a malicious notebook file containing elements that appear indistinguishable from legitimate controls and trigger execution when a user interacts with them. Successful exploitation allows theft of the user's authentication token and complete takeover of the Jupyter session through the REST API, including reading files, creating or modifying files, accessing kernels to execute arbitrary code, and creating terminals for shell access. This issue has been fixed in Notebook 7.5.6, JupyterLab 4.5.7, @jupyter-notebook/help-extension 7.5.6, and @jupyterlab/help-extension 4.5.7. As a workaround, disable the affected help extensions or set allowCommandLinker to false in the sanitizer configuration.

## References

- [https://github.com/jupyter/notebook/security/advisories/GHSA-rch3-82jr-f9w9](https://github.com/jupyter/notebook/security/advisories/GHSA-rch3-82jr-f9w9) (`x_refsource_CONFIRM`)

Affected packages
- `python312Packages.notebook` (7.4.4@nixos-25.11)
- `python313Packages.notebook` (7.4.4@nixos-25.11, 7.5.3@nixos-unstable)
- `python314Packages.notebook` (7.5.3@nixos-unstable)
- `python312Packages.jupyterlab` (4.4.5@nixos-25.11)
- `python313Packages.jupyterlab` (4.4.5@nixos-25.11, 4.5.3@nixos-unstable)
- `python314Packages.jupyterlab` (4.5.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517659
