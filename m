From: "pacaroha" <pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HashiCorp supply-chain attack (HCSEC-2026-64)
Date: Tue, 08 Dec 2026 18:04:16 +0000
Message-ID: <599511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599511
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HashiCorp recently (2026-12-07) had a breach via GitHub Actions. While the incident is still under ongoing investigation, they are [advising users to avoid automatically updating all HashiCorp software](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems/78844). (Once their investigation is complete, automatic updates should be reenabled.)

> On December 5, 2026, HashiCorp identified potentially malicious activity involving our continuous integration (CI) systems. We initiated an investigation and took steps to contain the activity. Our investigation includes assessing potential unauthorized access to credentials used in our software build, signing, and distribution processes, as well as any potential impact on published software releases.

> [...]

> While our investigation continues, we recommend that customers and users take the following precautions:

>  [...] 

> * Pin Terraform dependencies using HashiCorp dependency lock files to help prevent unintended changes to provider versions. Additional guidance is available in the Terraform Dependency Lock File documentation.
> * [...]
> * Temporarily avoid automated upgrades of Terraform, providers, and other HashiCorp software while we complete our investigation and rotate potentially affected signing credentials.

For more details, review HashiCorp's statement, linked and cited above, or [the original report of the incident](https://www.aikido.dev/blog/stolen-hashicorp-release-keys-users-at-risk) for more information.

This issue is intended to coordinate freezing (and later re-enabling) automatic updates of HashiCorp software in Nixpkgs.

attn HashiCorp package maintainers:

 - terraform: @Chili-Man, @kalbasit, @timstott, @zimbatm, @zowoq, @techknowlogick, @qjoly
 - terraform-ls: @martinbaillie, @06kellyjac
 - terraform-config-inspect: @drakon64
 - terraform-plugin-docs: @nlewo
 - terraform-mcp-server: @connerohnesorge, @pilz0
 - packer: @zimbatm, @Ma27, @techknowlogick, @qjoly, @jlesquembre
 - packer.plugins.*: @jlesquembre
 - vault: @rushmorem, @Chili-Man, @techknowlogick
 - vault-bin: @PsyanticY, @Chili-Man, @techknowlogick
 - consul: @vdemeester, @nh2, @techknowlogick
 - consul-template: @cpcloud
 - nomad: @rushmorem, @techknowlogick, @cottand
 - nomad-driver-podman: @cpcloud
 - nomad-pack: @techknowlogick
 - levant: @max-niederman
 - boundary: @06kellyjac, @techknowlogick
 - vagrant: @tylerjl
 - hcp: @dbreyfogle
 - hcdiag: @ethancedwards8
 - hclfmt: @zimbatm
 - copywrite: @dvcorreia
 - vscode-extensions.hashicorp.terraform: @rhoriguchi
 - vscode-extensions.hashicorp.hcl: @TheMaxMur
 
Nixpkgs maintainers who commit changes/updates to Terraform provider plugins: @zowoq, @NickCao 

and contributors who frequently deal with @KiaraGrouwstra, @Enzime

(We don't have maintainer metadata for providers. Should we?)

Third-party providers are less likely to be affected if HashiCorp release bots couldn't push to their source repos, but we still get metadata about those (including what repo from which to fetch the source code) for automatic updates from the HashiCorp Terraform registry, which is potentially implicated here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599511
