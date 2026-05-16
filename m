From: "DraconDev" <dracsharp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chore(sync): adopt AGPLv3 + CLA license stack
Date: Sat, 16 May 2026 10:35:50 +0000
Message-ID: <520803.patch.fe76a2c5e9d1@nixpkgs.nixlore.dev>
In-Reply-To: <520803@nixpkgs.nixlore.dev>
References: <520803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520803/commits/fe76a2c5e9d116ca6f5461809b33866ec179b9ea
X-GitHub-Login: DraconDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/cla.yml |  43 ++
 CLA.md                    |  50 +++
 COMMERCIAL-LICENSE.md     | 197 +++++++++
 CONTRIBUTING.md           | 898 +-------------------------------------
 LICENSE                   | 661 ++++++++++++++++++++++++++++
 5 files changed, 973 insertions(+), 876 deletions(-)
 create mode 100644 .github/workflows/cla.yml
 create mode 100644 CLA.md
 create mode 100644 COMMERCIAL-LICENSE.md
 create mode 100644 LICENSE

diff --git a/.github/workflows/cla.yml b/.github/workflows/cla.yml
new file mode 100644
index 000000000000..e5009241baa4
--- /dev/null
+++ b/.github/workflows/cla.yml
@@ -0,0 +1,43 @@
+name: "CLA Assistant"
+
+on:
+  pull_request_target:
+    types: [opened, synchronize]
+  issue_comment:
+    types: [created]
+
+jobs:
+  CLA-pr:
+    runs-on: ubuntu-latest
+    if: github.event_name == 'pull_request_target'
+    steps:
+      - name: "CLA Assistant"
+        uses: contributor-assistant/cla-assistant-action@v1.1.0
+        env:
+          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
+          PERSONAL_ACCESS_TOKEN: ${{ secrets.CLA_ACCESS_TOKEN }}
+        with:
+          path-to-document: ./CLA.md
+          allow-list: ""
+          corporate: false
+
+  CLA-sign:
+    runs-on: ubuntu-latest
+    if: github.event_name == 'issue_comment' && contains(github.event.comment.body, 'sign cla')
+    steps:
+      - name: "CLA Assistant"
+        uses: contributor-assistant/cla-assistant-action@v1.1.0
+        env:
+          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
+          PERSONAL_ACCESS_TOKEN: ${{ secrets.CLA_ACCESS_TOKEN }}
+        with:
+          path-to-document: ./CLA.md
+          allow-list: ""
+          corporate: false
+
+# -----------------------------------------------------------
+# NOTE: For this to work:
+# 1. Install CLA Assistant GitHub App: https://github.com/apps/cla-assistant
+# 2. Create a CLA_ACCESS_TOKEN secret with "repo:status" scope
+#    in your repo or organization settings.
+# -----------------------------------------------------------
\ No newline at end of file
diff --git a/CLA.md b/CLA.md
new file mode 100644
index 000000000000..ddc7d23e0e9e
--- /dev/null
+++ b/CLA.md
@@ -0,0 +1,50 @@
+# Contributor License Agreement (CLA)
+
+**Effective as of the date of the first Contribution to this Project.**
+
+## 1. Definitions
+
+- **"You"** or **"Your"** means the copyright owner who makes a Contribution to this Project.
+- **"Contribution"** means any work of authorship, including but not limited to code, documentation, bugs, issues, and suggestions that you submit to this Project.
+- **"Project Owner"** means the individual or entity identified in the repository's main page as the owner and maintainer of this Project.
+- **"This Project"** means the repository and all related materials where this CLA is present.
+
+## 2. Grant of Rights
+
+### Copyright License
+
+You grant to the Project Owner and to recipients of this Project's software a perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable copyright license to reproduce, prepare derivative works of, publicly display, publicly perform, sublicense, and distribute Your Contributions and such derivative works.
+
+### Patent License
+
+You grant to the Project Owner and to recipients of this Project's software a perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable patent license to make, have made, use, offer to sell, sell, import, and otherwise transfer Your Contributions and such derivative works, in any manner consistent with the Project's open source license (AGPLv3).
+
+### Grant-Back License
+
+You grant to the Project Owner a non-exclusive, royalty-free, irrevocable, worldwide license to use, modify, and sublicense Your Contributions under any license terms of the Project Owner's choosing, **including commercial and proprietary licenses**. This grant-back license enables the Project Owner to relicense Your Contributions in connection with the Project's commercial activities, including but not limited to dual-licensing under AGPLv3 and a commercial license.
+
+## 3. You Retain Copyright
+
+You acknowledge that you retain all copyright in Your Contributions. You represent that you have the right to grant the licenses in this CLA and that Your Contributions contain no content requiring a license from any third party.
+
+## 4. No Additional Obligations
+
+Your signing of this CLA does not obligate the Project Owner to accept or merge your Contributions. The Project Owner reserves the right to reject any Contribution for any reason or no reason.
+
+## 5. THIS CLA IS PROVIDED "AS IS"
+
+Except as explicitly stated in this CLA, Your Contributions are provided "AS IS" without warranty of any kind, either express or implied.
+
+## 6. Governing Law
+
+This CLA shall be governed by the laws of England and Wales, without regard to conflict of law principles.
+
+---
+
+## How to Sign
+
+By submitting a Contribution to this Project (including via pull request, issue, comment, or any other method), you agree to the terms of this CLA.
+
+For corporate Contributors: if you are submitting Contributions on behalf of an employer, your employer is deemed to have accepted this CLA on your behalf.
+
+For questions about this CLA, contact the Project Owner directly.
\ No newline at end of file
diff --git a/COMMERCIAL-LICENSE.md b/COMMERCIAL-LICENSE.md
new file mode 100644
index 000000000000..479938dbbe4a
--- /dev/null
+++ b/COMMERCIAL-LICENSE.md
@@ -0,0 +1,197 @@
+# Dracon Commercial License v2.0
+
+**Proprietary Use License — Effective 2026-05-16**
+
+## Preamble
+
+All Dracon software is available under the GNU Affero General Public License (AGPLv3) for open source, community, and non-commercial use. If you want to use Dracon software in a commercial product or service **without** being subject to the AGPL's source disclosure requirements, you need a Commercial License.
+
+This document constitutes a legally binding agreement between the licensee ("You" or "Your") and Dracon ("Licensor"). By purchasing or activating a Commercial License, You agree to be bound by these terms.
+
+---
+
+## 1. Definitions
+
+- **"Production Use"** means any use of Dracon Software in a live, revenue-generating, or publicly accessible context, including but not limited to: serving end users, supporting internal business operations, or enabling a commercial service. Evaluation, development, and testing use that does not serve end users or generate revenue is not Production Use.
+
+- **"Competing Product"** means any software product or service that (a) provides substantially similar functionality to the Dracon Software, (b) is developed, sold, or marketed by an organization that competes directly with Dracon's commercial offerings, and (c) either (i) uses Dracon Software as a core component, or (ii) is offered as a substitute for Dracon Software in the same market segment.
+
+- **"Licensed Instance"** means a single deployed instance of Dracon Software under this license. Each physical server, virtual machine, container, or distinct runtime environment counts as one Licensed Instance. Development and staging environments for the same production deployment do not require additional licenses.
+
+- **"Organization"** means the legal entity (company, LLC, partnership, or other organization) that is the licensee. This includes all subsidiaries and affiliates under common control.
+
+- **"Engineer"** means a full-time, part-time, or contract developer who contributes to software development using Dracon Software. A developer who spends less than 20% of their time on work involving Dracon counts as 0.5 engineers.
+
+---
+
+## 2. License Grant
+
+Subject to the terms and payment obligations in this agreement, Licensor grants You a non-exclusive, non-transferable, limited license to:
+
+1. **Use** Dracon Software in Your organization's internal development and production environments
+2. **Modify** Dracon Software for Your own internal purposes
+3. **Deploy** modified or unmodified versions of Dracon Software within Your Organization
+4. **Sublicense** to wholly-owned subsidiaries within Your corporate group, provided the sublicensee is bound by equivalent restrictions
+
+### What This License Does NOT Grant
+
+- **No** right to sublicense Dracon Software to third parties (except as above)
+- **No** ownership of Dracon's code, trademarks, patents, or other intellectual property
+- **No** right to use Dracon Software in a Competing Product
+- **No** right to distribute Dracon Software outside Your Organization
+
+---
+
+## 3. Pricing Tiers
+
+| Tier | Engineered By | Annual License Fee |
+|------|:-------------|:-------------------|
+| **Indie** | Up to 3 engineers | Free |
+| **Startup** | 4–10 engineers | Contact for pricing |
+| **Scale** | 11–50 engineers | Contact for pricing |
+| **Enterprise** | 51+ engineers or revenue > £5M/year | Contact for pricing |
+
+- Licenses are annual and recurring. Renewal is required to maintain active status.
+- Each Licensed Instance requires a separate license unless otherwise agreed in writing.
+- Licenses are priced per Organization, not per seat.
+
+For pricing inquiries: **license@dracon.uk**
+
+---
+
+## 4. Production Use Definition
+
+The Startup, Scale, and Enterprise tiers require a Commercial License for any **Production Use** of Dracon Software.
+
+**Production Use includes:**
+- Running Dracon Software in a live environment that serves end users or external clients
+- Running Dracon Software to support commercial operations (e.g., internal tooling that generates revenue)
+- Integrating Dracon Software into a product or service offered for sale or subscription
+
+**Production Use does NOT include:**
+- Development and testing in non-production environments
+- Personal or academic use not connected to commercial activity
+- Evaluation of Dracon Software for potential purchase (up to 90 days)
+- Internal use that does not serve end users or generate revenue
+
+If You are unsure whether Your use qualifies as Production Use, contact **license@dracon.uk** before deploying.
+
+---
+
+## 5. Competing Product Restriction
+
+**You may not use this Commercial License to develop, build, or enhance a Competing Product.**
+
+If Your organization develops software that competes with Dracon's commercial offerings, You are not eligible for a Commercial License. You may instead use Dracon Software under AGPLv3 in compliance with its terms, or negotiate a separate agreement with Dracon.
+
+Dracon reserves the right to verify compliance with this restriction and to terminate this license immediately upon discovering a violation.
+
+---
+
+## 6. Term and Termination
+
+**This license is effective for one (1) year from the date of purchase or activation.**
+
+It will renew automatically unless either party provides written notice of cancellation at least thirty (30) days before the renewal date.
+
+**Dracon may terminate this license immediately if You:**
+- Fail to pay the license fee when due
+- Violate the Competing Product restriction (Section 5)
+- Exceed the permitted number of Licensed Instances
+- Attempt to transfer this license to a third party
+- Breach any other term of this agreement and fail to cure within thirty (30) days of written notice
+
+Upon termination, You must cease all use of Dracon Software under this license. Sections 7, 8, 9, 10, and 12 survive termination.
+
+---
+
+## 7. Disclaimer of Warranty
+
+**DRACON SOFTWARE IS PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED.**
+
+To the maximum extent permitted by applicable law, Licensor disclaims all warranties, including but not limited to:
+- Implied warranties of merchantability
+- Implied warranties of fitness for a particular purpose
+- Implied warranties of non-infringement
+
+Licensor does not warrant that Dracon Software will meet Your requirements, that it will be error-free, or that it will operate without interruption.
+
+---
+
+## 8. Limitation of Liability
+
+**TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT SHALL LICENSOR BE LIABLE FOR ANY INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF PROFITS, DATA, BUSINESS, OR GOODWILL) ARISING OUT OF OR RELATED TO THIS AGREEMENT OR YOUR USE OF DRACON SOFTWARE, EVEN IF LICENSOR HAS BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.**
+
+**LICENSOR'S TOTAL CUMULATIVE LIABILITY UNDER THIS AGREEMENT SHALL NOT EXCEED THE ANNUAL LICENSE FEE PAID BY YOU FOR THE SPECIFIC LICENSE GIVING RISE TO THE CLAIM.**
+
+This limitation applies regardless of the form of action, whether in contract, tort, strict liability, or otherwise.
+
+---
+
+## 9. Indemnification
+
+**You agree to indemnify, defend, and hold harmless Licensor and its officers, directors, employees, and agents from and against any and all claims, damages, losses, costs, and expenses (including reasonable legal fees) arising out of or related to:**
+
+- Your use of Dracon Software in violation of this agreement
+- Your violation of any third-party rights
+- Your production application of Dracon Software (including any claims by end users or customers)
+
+---
+
+## 10. Governing Law and Dispute Resolution
+
+**This agreement shall be governed by and construed in accordance with the laws of England and Wales.**
+
+Any dispute arising out of or relating to this agreement shall be subject to the exclusive jurisdiction of the courts of England and Wales. Both parties consent to the jurisdiction of those courts for any legal proceedings.
+
+If a dispute arises, the parties will attempt to resolve it through good-faith negotiation for thirty (30) days before either party may initiate court proceedings.
+
+---
+
+## 11. Compatibility with Open Source
+
+If You qualify under the AGPLv3 terms, You may use Dracon Software under AGPLv3 at no cost. The Commercial License and AGPLv3 are mutually exclusive: if You have an active Commercial License, the AGPLv3 terms do not apply to Your use. If Your Commercial License expires or is terminated, You must either renew or comply with AGPLv3.
+
+AGPLv3 remains available for:
+- Open source projects that distribute source code under AGPLv3
+- Internal/non-commercial use by organizations without a Commercial License
+- Academic and educational institutions
+- Evaluation purposes (up to 90 days)
+
+---
+
+## 12. General Provisions
+
+- **Entire Agreement**: This agreement constitutes the entire understanding between the parties and supersedes all prior agreements, representations, and understandings.
+
+- **Amendments**: This agreement may only be amended by written agreement signed by both parties.
+
+- **Waiver**: Failure to enforce any provision of this agreement does not constitute a waiver of that provision or any other provision.
+
+- **Severability**: If any provision of this agreement is held invalid or unenforceable, the remaining provisions continue in full force and effect.
+
+- **Assignment**: You may not assign this agreement or any rights under it without Licensor's prior written consent. Licensor may assign this agreement to a successor in interest in connection with a merger, acquisition, or sale of substantially all of its assets.
+
+- **Force Majeure**: Licensor is not liable for any failure or delay due to causes beyond its reasonable control.
+
+---
+
+## 13. How to Purchase
+
+1. Contact **license@dracon.uk** with a brief description of Your use case and the number of engineers using Dracon Software
+2. We'll respond within two (2) business days with a tailored quote
+3. Upon agreement and payment, You'll receive a signed Commercial License certificate
+4. Retain the certificate for Your records as proof of license
+
+---
+
+## 14. Enterprise and Custom Agreements
+
+If Your organization has specific requirements — including custom pricing, on-premises deployment support, or bespoke contractual terms — contact **license@dracon.uk** to discuss a tailored agreement.
+
+If You already have a signed agreement with Dracon, Your existing terms apply. Contact **license@dracon.uk** to confirm.
+
+---
+
+*Dracon — Sovereign tools. Compile-time guarantees.*
+*Website: https://dracon.uk | Email: license@dracon.uk*
\ No newline at end of file
diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 9d2b42e194d2..f486c53b9e3c 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -1,890 +1,36 @@
-# Contributing to Nixpkgs
+# Contributing to Dracon Projects
 
-This document is for people wanting to contribute to Nixpkgs.
-This involves changes that are proposed using [GitHub](https://github.com) [pull requests](https://docs.github.com/pull-requests) to the [Nixpkgs repository](https://github.com/nixos/nixpkgs).
+Thank you for your interest in contributing to Dracon projects.
 
-A GitHub account is recommended, which you can sign up for [here](https://github.com/signup).
-See [here](https://discourse.nixos.org/t/about-the-patches-category/477) for how to contribute without a GitHub account.
+## License
 
-This document assumes that you already know how to use GitHub and Git.
-If that's not the case, we recommend learning about it [here](https://docs.github.com/en/get-started/quickstart/hello-world).
+All contributions are subject to the terms of the [AGPLv3 license](./LICENSE) and the [Contributor License Agreement (CLA)](./CLA.md).
 
-## Overview
-[overview]: #overview
+**By submitting a Contribution (including via pull request, issue, comment, or any other method), you agree to be bound by both the AGPLv3 license and the CLA.**
 
-This file contains general contributing information.
-More specific information about individual parts of Nixpkgs can be found here:
-- [`doc`](./doc/README.md): Sources and infrastructure for the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/)
-- [`lib`](./lib/README.md): Sources and documentation of the [library functions](https://nixos.org/manual/nixpkgs/stable/#chap-functions)
-- [`maintainers`](./maintainers/README.md): Nixpkgs maintainer and team listings, maintainer scripts
-- [`nixos`](./nixos/README.md): Implementation of [NixOS](https://nixos.org/manual/nixos/stable/)
-- [`pkgs`](./pkgs/README.md): Package and [builder](https://nixos.org/manual/nixpkgs/stable/#part-builders) definitions
+## Before You Submit a Pull Request
 
-# How to's
+1. **Read the CLA** — Make sure you understand and agree to the [Contributor License Agreement](./CLA.md) before submitting any Contribution.
+2. **Fork and branch** — Create a feature branch from `main` for your changes.
+3. **Write clean, idiomatic code** — Follow the existing style and conventions of the project.
+4. **Test your changes** — Ensure all existing and new tests pass before opening a PR.
+5. **Describe your changes** — Include a clear PR description explaining *what* changed and *why*.
+6. **Keep scope small** — One PR per logical change. Don't bundle unrelated fixes.
 
-## How to create pull requests
-[pr-create]: #how-to-create-pull-requests
+## Code of Conduct
 
-This section describes how changes can be proposed with a pull request (PR).
+All contributors are expected to behave professionally and respectfully. We do not tolerate harassment, discrimination, or hostile behavior in any form.
 
-> [!Note]
-> Be aware that contributing implies licensing those contributions under the terms of [COPYING](./COPYING), an MIT-like license.
+## Getting Help
 
-0. Set up a local version of Nixpkgs to work with:
-   1. [Fork](https://docs.github.com/en/get-started/quickstart/fork-a-repo#forking-a-repository) the [Nixpkgs repository](https://github.com/nixos/nixpkgs).
-   1. [Clone the forked repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#cloning-your-forked-repository) into a local `nixpkgs` directory.
-   1. [Configure the upstream Nixpkgs repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#configuring-git-to-sync-your-fork-with-the-upstream-repository).
+If you have questions or need guidance, open an issue or reach out to the maintainers directly.
 
-1. Select the appropriate [base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-branches#working-with-branches) for the change, as [described here][branch].
-   If in doubt, use `master`.
-   This can be changed later by [rebasing][rebase].
+## Legal Notes
 
-2. Create a new Git branch, ideally such that:
-   - The name of the branch hints at your change, e.g. `update-hello`.
-   - The branch contains the most recent base branch.
+- You must have the right to submit the work you are contributing.
+- All contributions will be licensed under AGPLv3.
+- By contributing, you grant the Project Owner the rights described in the CLA, including the right to relicense your contributions under commercial terms where applicable.
 
-   We'll assume the base branch `master` here.
+---
 
-   ```bash
-   # Make sure you have the latest changes from upstream Nixpkgs
-   git fetch upstream
-
-   # Create and switch to a new branch, based on the base branch in Nixpkgs
-   git switch --create update-hello upstream/master
-   ```
-
-   To avoid potentially having to download and build many derivations, you can base on a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:
-   - The commit of the latest `nixpkgs-unstable` channel, available [here](https://channels.nixos.org/nixpkgs-unstable/git-revision).
-   - The commit of a local Nixpkgs downloaded using [nix-channel](https://nixos.org/manual/nix/stable/command-ref/nix-channel), available using `nix-instantiate --eval --expr '(import <nixpkgs/lib>).trivial.revisionWithDefault null'`
-   - If you're using NixOS, the commit of your NixOS installation, available with `nixos-version --revision`.
-
-   You can use this commit instead of `upstream/master` in the above command:
-   ```bash
-   # Here, b9c03fbb is an example commit from nixpkgs-unstable
-   git switch --create update-hello b9c03fbb
-   ```
-
-3. Make your changes in the local Nixpkgs repository and:
-   - Adhere to both the [general code conventions][code-conventions], and the relevant [specific code conventions][overview].
-   - Test the changes.
-   - If necessary, document the changes.
-
-   See the [overview section][overview] for more specific information.
-
-4. Commit your changes using `git commit`.
-   Make sure to adhere to the [commit conventions](#commit-conventions).
-
-   Repeat the steps 3-4 as many times as necessary.
-   Advance to the next step once all the commits make sense together.
-   You can view your commits with `git log`.
-
-5. Push your commits to your fork of Nixpkgs:
-   ```
-   git push --set-upstream origin HEAD
-   ```
-
-   The above command will output a link to directly do the next step:
-   ```
-   remote: Create a pull request for 'update-hello' on GitHub by visiting:
-   remote:      https://github.com/myUser/nixpkgs/pull/new/update-hello
-   ```
-
-6. [Create a pull request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-a-pull-request#creating-the-pull-request) from the new branch in your Nixpkgs fork to the upstream Nixpkgs repository.
-   Use the branch from step 1 as the PR's base branch.
-   Go through the [pull request template][pr-template].
-
-7. Respond to review comments and potentially to CI failures and merge conflicts by updating the PR.
-   Always keep it in a mergeable state.
-
-   The non-technical side of this process is covered in [I opened a PR, how do I get it merged?](#i-opened-a-pr-how-do-i-get-it-merged).
-
-   The [ofborg](https://github.com/NixOS/ofborg) CI system will perform checks to ensure code quality.
-   You can see the results at the bottom of the PR.
-   See [the ofborg Readme](https://github.com/NixOS/ofborg#readme) for more details.
-
-   - To add new commits, repeat steps 3-4 and push the result:
-     ```
-     git push
-     ```
-
-   - To change existing commits, [rewrite the Git history](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History).
-     Useful Git commands for this are `git commit --patch --amend` and `git rebase --interactive`.
-     With a rewritten history you need to force-push the commits:
-     ```
-     git push --force-with-lease
-     ```
-
-   - If there are merge conflicts, you will have to [rebase the branch](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) onto the current **base branch**.
-     Sometimes this can be done [on GitHub directly](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/keeping-your-pull-request-in-sync-with-the-base-branch#updating-your-pull-request-branch).
-     To rebase locally:
-     ```
-     git fetch upstream
-     git rebase upstream/master
-     git push --force-with-lease
-     ```
-
-     Use the base branch from step 1 instead of `upstream/master`.
-
-   - If you need to change the base branch, [rebase][rebase].
-
-8. If your PR is merged and [acceptable for releases][release-acceptable], you may [backport][pr-backport] it.
-
-### Pull request template
-[pr-template]: #pull-request-template
-
-The pull request template helps to determine which steps have been taken so far.
-Details not covered by the title and links to existing related issues should go at the top.
-
-When a PR is created, it will be pre-populated with some checkboxes.
-
-#### Tested using sandboxing
-
-When sandbox builds are enabled, Nix will set up an isolated environment for each build process.
-It is used to remove further hidden dependencies set by the build environment, to improve reproducibility.
-This includes access to the network during the build outside of `fetch*` functions and files outside the Nix store.
-Depending on the operating system, access to other resources is blocked as well; see [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
-
-Please test builds with sandboxing enabled, because it is also used in [Hydra](https://nixos.org/hydra).
-
-If you are on Linux, sandboxing is enabled by default.
-On other platforms, sandboxing is disabled by default due to a small performance hit on each build.
-
-Please enable sandboxing **before** building the package by adding the following to `/etc/nix/nix.conf`:
-
-  ```ini
-  sandbox = true
-  ```
-
-#### Built on platform(s)
-
-Many Nix packages are designed to run on multiple platforms.
-As such, it’s important to let the maintainer know which platforms you have tested on.
-It’s not always practical to test all platforms, and it’s not required for a pull request to be merged.
-Only check the platforms you tested the build on in this section.
-
-#### Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
-
-Packages with automated tests are likely merged quicker, because they don’t require as much manual testing.
-If there are existing tests for the package, they should be run.
-NixOS tests can only be run on linux.
-For more details on writing and running tests, see the [section in the NixOS manual](https://nixos.org/nixos/manual/index.html#sec-nixos-tests).
-
-#### Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
-
-If you are modifying a package, you can use `nixpkgs-review` to make sure all packages that depend on the updated package still build.
-It can work on uncommitted changes with the `wip` option or on a specific pull request.
-
-Review changes from pull request number 12345:
-
-```ShellSession
-nix-shell -p nixpkgs-review --run "nixpkgs-review pr 12345"
-```
-
-Alternatively, with flakes (and analogously for the other commands below):
-
-```ShellSession
-nix run nixpkgs#nixpkgs-review -- pr 12345
-```
-
-Review uncommitted changes:
-
-```ShellSession
-nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
-```
-
-Review changes from the last commit:
-
-```ShellSession
-nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
-```
-
-#### Tested execution of all binary files (usually in `./result/bin/`)
-
-It's important to test a modified package's executables.
-Look into `./result/bin` and run all files in there, or at a minimum, the main executable.
-For example, if you make a change to `texlive`, you probably would only check the binaries associated with the change you made, rather than testing all of them.
-
-#### Meets Nixpkgs contribution standards
-
-The last checkbox is about whether it fits the guidelines in this `CONTRIBUTING.md` file.
-This document details our standards for commit messages, reviews, licensing of contributions, etc...
-Everyone should read and understand these standards before submitting a pull request.
-
-### Rebasing between branches (i.e. from `master` to `staging`)
-[rebase]: #rebasing-between-branches-ie-from-master-to-staging
-
-Sometimes, changes must be rebased between branches.
-One example is, if the number of rebuilds caused is too large for the original target branch.
-
-In the following example, the current `feature` branch is based on `master`, and we rebase it to have the PR target `staging`.
-We rebase on the _merge base_ between `master` and `staging` to avoid too many local rebuilds.
-
-
-```console
-# Rebase your commits onto the common merge base
-git rebase --onto upstream/staging... upstream/master
-# Force push your changes
-git push origin feature --force-with-lease
-```
-
-The syntax `upstream/staging...` is equivalent to `upstream/staging...HEAD` and stands for the merge base between `upstream/staging` and `HEAD` (hence between `upstream/staging` and `upstream/master`).
-
-Then use the *Edit* button in the upper right corner of the GitHub PR, and switch the base branch from `master` to `staging`.
-*After* the PR has been retargeted, a final rebase onto the target branch might be needed to resolve merge conflicts.
-
-```console
-# Rebase onto target branch
-git rebase upstream/staging
-# Review and fixup possible conflicts
-git status
-# Force push your changes
-git push origin feature --force-with-lease
-```
-
-## How to backport pull requests
-[pr-backport]: #how-to-backport-pull-requests
-
-Once a PR has been merged, a backport to the corresponding `release-YY.MM` branch can be created.
-
-### Automatically backporting changes
-
-> [!Note]
-> You have to be a [Nixpkgs maintainer](./maintainers) to automatically create a backport pull request.
-
-Add the [`backport release-YY.MM` label](https://github.com/NixOS/nixpkgs/labels?q=backport) to the PR on the `master` branch.
-This will cause [a GitHub Action](.github/workflows/backport.yml) to open a new PR to the `release-YY.MM` branch a few minutes later.
-This can be done on both open or already merged pull requests.
-
-### Manually backporting changes
-
-To manually create a backport, follow [the standard pull request process][pr-create], but:
-
-- Use `release-YY.MM` for the base branch, both for the local branch and the pull request.
-
-> [!Warning]
-> Do not use the `nixos-YY.MM` branch.
-> It points to the latest _tested_ release channel commit.
-
-- Instead of manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit.
-  Use `git cherry-pick -x <commit>` when the reason is obvious, for example for minor version bumps and fixes.
-  Otherwise, use `git cherry-pick -xe <commit>` to add a reason for the backport.
-  Here is [an example](https://github.com/nixos/nixpkgs/commit/5688c39af5a6c5f3d646343443683da880eaefb8).
-
-> [!Warning]
-> Ensure the commits exist on the `master` branch.
-> In the case of squashed or rebased merges, the commit hash will change and the new commits can be found in the merge message at the bottom of the `master` pull request.
-
-- In the pull request description, link to the original pull request to `master`.
-  The pull request title should include `[YY.MM]` matching the release you're backporting to.
-
-## How to review pull requests
-[pr-review]: #how-to-review-pull-requests
-
-The Nixpkgs project receives a high number of pull requests.
-Anyone may review and approve PRs and it is an important contribution to the project.
-
-The high change rate makes any PR that remains open for too long subject to merge conflicts.
-To avoid extra work, reviewing PRs timely and being responsive is key.
-GitHub provides sort filters to see the [most recently updated](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-desc) pull requests.
-We highly encourage looking at [this list of ready to merge, unreviewed pull requests](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+review%3Anone+status%3Asuccess+no%3Aproject+no%3Aassignee+no%3Amilestone).
-
-Controversial changes can lead to controversial opinions, but it is important to respect every community member and their work.
-Always be nice and polite.
-
-GitHub provides reactions for quick feedback to pull requests or comments.
-The thumb-down reaction should be used with care and, if possible, accompanied with explanation for the submitter to improve their contribution.
-
-When doing a review:
-- Aim to drive the proposal to a timely conclusion.
-- Focus on the proposed changes and keep the scope narrow.
-- Help the contributor prioritise their efforts towards getting their change merged.
-
-If you find anything related that could be improved but is not immediately required for acceptance, consider:
-- Implementing the changes yourself in a follow-up pull request,
-- Tracking your idea in an issue,
-- Offering to review a follow-up pull request,
-- Making concrete [suggestions](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/incorporating-feedback-in-your-pull-request) in the same pull request.
-
-For example, follow-up changes could involve refactoring code in the affected files.
-
-But please remember not to make such additional considerations a blocker, and communicate that to the contributor, for example by following the [conventional comments](https://conventionalcomments.org) pattern.
-If the related change is essential for the contribution at hand, make clear why you think it is important to address that first.
-
-Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
-
-All the review templates provided are generic examples.
-Their usage is optional and the reviewer is free to adapt them.
-
-To get more information about how to review specific parts of Nixpkgs, refer to the documents linked to in the [overview section][overview].
-
-If a pull request contains documentation changes that might require feedback from the documentation team, ping [@NixOS/documentation-team](https://github.com/orgs/nixos/teams/documentation-team) on the pull request.
-
-If you have enough knowledge and experience in a topic and would like to be a long-term reviewer for related submissions, please contact the current reviewers for that topic.
-The main reviewers for a topic can be hard to find as there is no list, but checking past pull requests or git-blaming the code can give some hints.
-
-## How to merge pull requests yourself
-[pr-merge]: #how-to-merge-pull-requests
-
-You can invoke the nixpkgs-merge-bot by commenting `@NixOS/nixpkgs-merge-bot merge`.
-The bot will verify the following conditions, refusing to merge otherwise:
-
-- the PR author should be @r-ryantm or a Nixpkgs committer;
-- the invoker should be among the package maintainers on the targeted branch;
-- the package should reside in `pkgs/by-name`.
-
-Required status checks prevent PRs that fail them ("PR / ..." jobs) from being merged. Ofborg is not required by the checks.
-
-For other pull requests, please see [I opened a PR, how do I get it merged?](#i-opened-a-pr-how-do-i-get-it-merged).
-
-In case the PR is stuck waiting for the author to apply a trivial change and the author allowed members to modify the PR, consider applying it yourself.
-You should pay extra attention to make sure the addition doesn't go against the idea of the original PR and would not be opposed by the author.
-
-Please see the [`nixpkgs-committers` repository](https://github.com/NixOS/nixpkgs-committers) for information on how to proceed to be granted this level of access.
-
-As a maintainer, when you leave the Nix community, please create an issue or post on [Discourse](https://discourse.nixos.org) with references to the packages and modules you maintained, so they can be taken over by other contributors.
-
-# Flow of merged pull requests
-
-After a pull request is merged, it eventually makes it to [Hydra](https://hydra.nixos.org).
-Hydra regularly evaluates and builds Nixpkgs, updating [the official channels](https://channels.nixos.org) when their jobs succeed.
-See [Nix Channel Status](https://status.nixos.org) for the current channel states.
-
-Our primary development branches and their related channels are:
-
-- `master`: The main branch, used for the unstable channels `nixos-unstable`, `nixos-unstable-small` and `nixpkgs-unstable`.
-- `release-YY.MM`: The release branches, used for the stable channels `nixos-YY.MM`, `nixos-YY.MM-small` and `nixpkgs-YY.MM-darwin`.
-
-When a channel is updated, its corresponding branch is also updated to the same commit.
-Example: The [`nixpkgs-unstable` branch](https://github.com/nixos/nixpkgs/tree/nixpkgs-unstable) corresponds to the commit from the [`nixpkgs-unstable` channel](https://channels.nixos.org/nixpkgs-unstable).
-
-Nixpkgs is tied to the NixOS release process, which is documented in the [NixOS Release Wiki](https://nixos.github.io/release-wiki/).
-
-See [this section][branch] to know when to use the release branches.
-
-## Staging
-[staging]: #staging
-
-The staging workflow exists to batch Hydra builds of many packages together.
-It is coordinated in the [Staging room](https://matrix.to/#/#staging:nixos.org) on Matrix.
-
-It works by directing commits that cause [mass rebuilds][mass-rebuild] to a separate `staging` branch that isn't directly built by Hydra.
-Regularly, the `staging` branch is _manually_ merged into a `staging-next` branch to be built by Hydra using the [`nixpkgs:staging-next` jobset](https://hydra.nixos.org/jobset/nixpkgs/staging-next).
-The `staging-next` branch should then only receive changes that fix Hydra builds; **for anything else, ask the [Staging room](https://matrix.to/#/#staging:nixos.org) first**.
-Once it is verified that there are no major regressions, `staging-next` is merged into `master` using [a pull request](https://github.com/NixOS/nixpkgs/issues?q=label%3A%224.workflow%3A+staging%22).
-This is done manually to ensure it's a good use of Hydra's computing resources.
-Since `staging-next` is separate from `staging`, you may merge changes into `staging` at any time.
-
-In order for the `staging` and `staging-next` branches to be up-to-date with the latest commits on `master`, there are regular _automated_ merges from `master` into `staging-next`, and from `staging-next` into `staging`.
-This is implemented using GitHub workflows [here](.github/workflows/periodic-merge-6h.yml) and [here](.github/workflows/periodic-merge-24h.yml).
-
-> [!Note]
-> Changes must be well tested before being merged into any branch.
-> Hydra builds should not be used as a testing platform.
-
-Here is a Git history diagram showing the flow of commits between the three branches:
-```mermaid
-%%{init: {
-    'theme': 'base',
-    'themeVariables': {
-        'gitInv0': '#ff0000',
-        'gitInv1': '#ff0000',
-        'git2': '#ff4444',
-        'commitLabelFontSize': '15px'
-    },
-    'gitGraph': {
-        'showCommitLabel':true,
-        'mainBranchName': 'master',
-        'rotateCommitLabel': true
-    }
-} }%%
-gitGraph
-    commit id:" "
-    branch staging
-    commit id:"  "
-    branch staging-next
-
-    merge master id:"automatic"
-    checkout staging
-    merge staging-next id:"automatic "
-
-    checkout staging-next
-    merge staging type:HIGHLIGHT id:"manual"
-    commit id:"fixup"
-
-    checkout master
-    checkout staging
-    checkout master
-    commit id:"       "
-    checkout staging-next
-    merge master id:"automatic  "
-    checkout staging
-    merge staging-next id:"automatic   "
-
-    checkout staging-next
-    commit id:"fixup "
-    checkout master
-    merge staging-next type:HIGHLIGHT id:"manual (PR)"
-```
-
-
-Here's an overview of the different branches:
-
-| branch | `master` | `staging-next` | `staging` | [`staging-nixos`][test-driver-rebuild] |
-| --- | --- | --- | --- | --- |
-| Used for development | ✔️ | ❌ | ✔️ | ✔️ |
-| Built by Hydra | ✔️ | ✔️ | ❌ | ❌ |
-| [Mass rebuilds][mass-rebuild] | ❌ | ⚠️  Only to fix Hydra builds | ✔️ | ❌[^1]  |
-| Critical security fixes | ✔️ for non-mass-rebuilds | ✔️ for mass-rebuilds | ❌ | ✔️ |
-| Automatically merged into | `staging-next` & `staging-nixos` | `staging` | - | - |
-| Manually merged into | - | `master` | `staging-next` | `master` |
-
-The staging workflow is used for all stable branches with corresponding names:
-- `master`/`release-YY.MM`
-- `staging`/`staging-YY.MM`
-- `staging-next`/`staging-next-YY.MM`
-
-[^1]: Except changes that cause no more rebuilds than kernel updates
-
-# Conventions
-
-## Branch conventions
-<!-- This section is relevant to both contributors and reviewers -->
-[branch]: #branch-conventions
-
-Most changes should go to `master`, but sometimes other branches should be used instead.
-Use the following decision process to figure out the right branch:
-
-Is the change [acceptable for releases][release-acceptable] and do you wish to have the change in the release?
-- No: Use the `master` branch, do not backport the pull request.
-- Yes: Can the change be implemented the same way on the `master` and release branches?
-  For example, a package's major version might differ between the `master` and release branches, such that separate security patches are required.
-  - Yes: Use the `master` branch and [backport the pull request](#how-to-backport-pull-requests).
-  - No: Create separate pull requests to the `master` and `release-YY.MM` branches.
-
-If the change causes a [mass rebuild][mass-rebuild], use the `staging` branch instead:
-- Mass rebuilds to `master` should go to `staging` instead.
-- Mass rebuilds to `release-YY.MM` should go to `staging-YY.MM` instead.
-
-See [this section][staging] for how such changes propagate between the branches.
-
-### Changes acceptable for releases
-[release-acceptable]: #changes-acceptable-for-releases
-
-Only changes to _supported_ releases may be accepted.
-The oldest supported release (`YYMM`) can be found using
-```
-nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
-```
-
-The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
-Here are some examples of changes that are okay to backport:
-- ✔️ New packages, modules and functions
-- ✔️ Security fixes
-- ✔️ Package version updates
-  - ✔️ Patch versions with fixes
-  - ✔️ Minor versions with new functionality, but no breaking changes
-
-In addition, major package version updates with breaking changes are also acceptable for:
-- ✔️ Services that would fail without up-to-date client software, such as `spotify`, `steam`, and `discord`
-- ✔️ Security critical applications, such as `firefox` and `chromium`
-
-### Changes causing mass rebuilds
-[mass-rebuild]: #changes-causing-mass-rebuilds
-
-Which changes cause mass rebuilds is not formally defined.
-In order to help the decision, CI automatically assigns [`rebuild` labels](https://github.com/NixOS/nixpkgs/labels?q=rebuild) to pull requests based on the number of packages they cause rebuilds for.
-As a rule of thumb, if the number of rebuilds is **500 or more**, consider targeting the `staging` branch instead of `master`; if the number is **1000 or more**, the pull request causes a mass rebuild, and should target the `staging` branch.
-See [previously merged pull requests to the staging branches](https://github.com/NixOS/nixpkgs/issues?q=base%3Astaging+-base%3Astaging-next+is%3Amerged) to get a sense for what changes are considered mass rebuilds.
-
-Please note that changes to the Linux kernel are an exception to this rule.
-These PRs go to `staging-nixos`, see [the next section for more context](#changes-rebuilding-all-tests).
-
-### Changes rebuilding all NixOS tests
-[test-driver-rebuild]: #changes-rebuilding-all-nixos-tests
-
-Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
-These changes pose a significant impact on the build infrastructure.
-
-Hence, these PRs should either target a `staging`-branch or `staging-nixos`, provided one of following conditions applies:
-
-* The label `10.rebuild-nixos-tests` is set, or
-* The PR is a change affecting the Linux kernel.
-
-The branch gets merged whenever mainline kernel updates or critical security fixes land on the branch.
-This usually happens on a weekly basis.
-
-Backports are not handled by such a branch.
-The relevant PRs from this branch must be backported manually.
-
-## Commit conventions
-[commit-conventions]: #commit-conventions
-
-- Create one commit for each logical unit.
-
-- If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case.
-  Use `git rebase -i`.
-  See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
-
-- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
-
-- When adding yourself to `maintainer-list.nix`, make a separate commit with the message `maintainers: add <handle>`.
-  Add the commit before those making changes to the package or module.
-  See [Nixpkgs Maintainers](./maintainers/README.md) for details.
-
-- Make sure you read about any commit conventions specific to the area you're touching.
-  See:
-  - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
-  - [Commit conventions](./lib/README.md#commit-conventions) for changes to `lib`.
-  - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
-  - [Commit conventions](./pkgs/README.md#commit-conventions) for changes to `pkgs`.
-
-### Writing good commit messages
-[writing-good-commit-messages]: #writing-good-commit-messages
-
-It's important to include relevant information in the *commit message*, so others can later understand *why* a change was made.
-While this potentially can be understood by reading code, PR discussion or upstream changes, doing so often requires a lot of work.
-
-Simple package version updates need to include the attribute name, old and new versions, as well as a reference to the release notes or changelog.
-Package upgrades with more extensive changes require more verbose commit messages.
-
-## Review and Merge conventions
-
-Comments on Pull Requests are considered non-blocking by default.
-Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
-A reviewer who submits a blocking review should be available for discussion and re-review.
-An abandoned review may be dismissed after reasonable time was given at the discretion of the merger.
-
-All suggestions for change, blocking or not, should be acknowledged before merge.
-This can happen implicitly by applying the suggestion, or explicitly by rejecting it.
-
-To make changes on commit structure and commit messages or apply simple suggestions, committers are encouraged to [checkout the PR](https://cli.github.com/manual/gh_pr_checkout) and push directly to the contributor's branch before merging.
-Committers will carefully weigh the cost of another review cycle against the feelings of the contributor when pushing to their branch.
-They should also transparently communicate which changes they made.
-If a contributor does not want committers to push to their branch, they must uncheck the "Allow edits and access to secrets by maintainers" box explicitly.
-
-> [!WARNING]
-> Committers: Branches created via `gh pr checkout` can't be pushed with `--force-with-lease`, so do a sanity check before pushing.
-
-## Code conventions
-[code-conventions]: #code-conventions
-
-### Release notes
-
-If you removed packages or made some major NixOS changes, write about it in the next release notes in [`nixos/doc/manual/release-notes`](./nixos/doc/manual/release-notes).
-
-### File naming and organisation
-
-Names of files and directories should be in lowercase, with dashes between words — kebab case, not camel case.
-For instance, it should be `all-packages.nix`, not `allPackages.nix` or `AllPackages.nix`.
-
-### Formatting
-
-CI [enforces](./.github/workflows/lint.yml) all Nix files to be formatted using the [official Nix formatter](https://github.com/NixOS/nixfmt).
-
-You can ensure this locally using either of these commands:
-```
-nix-shell --run treefmt
-nix develop --command treefmt
-nix fmt
-```
-
-If you're starting your editor in `nix-shell` or `nix develop`, you can also set it up to automatically run `treefmt` on save.
-
-If you have any problems with formatting, please ping the [formatting team](https://nixos.org/community/teams/formatting/) via [@NixOS/nix-formatting](https://github.com/orgs/NixOS/teams/nix-formatting).
-
-### Syntax
-
-- Set up [editorconfig](https://editorconfig.org) for your editor, such that [the settings](./.editorconfig) are automatically applied.
-
-- Use `lowerCamelCase` for variable names, not `UpperCamelCase`.
-  Note, this rule does not apply to package attribute names, which instead follow the rules in [package naming](./pkgs/README.md#package-naming).
-
-- Functions should list their expected arguments as precisely as possible.
-  That is, write
-
-  ```nix
-  {
-    stdenv,
-    fetchurl,
-    perl,
-  }:
-  <...>
-  ```
-
-  instead of
-
-  ```nix
-  args: with args; <...>
-  ```
-
-  or
-
-  ```nix
-  {
-    stdenv,
-    fetchurl,
-    perl,
-    ...
-  }:
-  <...>
-  ```
-
-  For functions that are truly generic in the number of arguments, but have some required arguments, you should write them using an `@`-pattern:
-
-  ```nix
-  {
-    stdenv,
-    doCoverageAnalysis ? false,
-    ...
-  }@args:
-
-  stdenv.mkDerivation (args // { foo = if doCoverageAnalysis then "bla" else ""; })
-  ```
-
-  instead of
-
-  ```nix
-  args:
-
-  args.stdenv.mkDerivation (
-    args
-    // {
-      foo = if args ? doCoverageAnalysis && args.doCoverageAnalysis then "bla" else "";
-    }
-  )
-  ```
-
-- Unnecessary string conversions should be avoided.
-  Do
-
-  ```nix
-  { tag = version; }
-  ```
-
-  instead of
-
-  ```nix
-  { tag = "${version}"; }
-  ```
-
-- Building lists conditionally _should_ be done with `lib.optional(s)` instead of using `if cond then [ ... ] else null` or `if cond then [ ... ] else [ ]`.
-
-  ```nix
-  { buildInputs = lib.optional stdenv.hostPlatform.isDarwin iconv; }
-  ```
-
-  instead of
-
-  ```nix
-  { buildInputs = if stdenv.hostPlatform.isDarwin then [ iconv ] else null; }
-  ```
-
-  As an exception, an explicit conditional expression with null can be used when fixing an important bug without triggering a mass rebuild.
-  If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
-
-- Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
-  The purpose of this is:
-   - to avoid churn as contributors with different style preferences undo each other's changes,
-   - to ensure that style rules are written down and consistent (and can thus be followed when authoring changes, reducing review cycles),
-   - and to encourage reviews to focus on more impactful considerations.
-
-# Practical contributing advice
-
-To contribute effectively and efficiently, you need to be aware of how the process generally works.
-This section aims to document the process as we live it in Nixpkgs to set the right expectations and give practical tips on how to work with it.
-
-## I opened a PR, how do I get it merged?
-[i-opened-a-pr-how-do-i-get-it-merged]:#i-opened-a-pr-how-do-i-get-it-merged
-
-In order for your PR to be merged, a committer needs to review and merge it.
-Because committers are mostly independent, unpaid volunteers, this can take time.
-It is entirely normal for your PR to sit around without any feedback for days, weeks or sometimes even months.
-We strive to avoid this, but the reality is that it happens frequently.
-Even when you get feedback, follow-ups may take just as long.
-Don't be intimidated and kindly ask for feedback again every so often.
-If your change is good, it will eventually be merged.
-
-You can often speed up the process by understanding the committer's perspective and preparing your PR with reviewing in mind.
-
-### The committer's perspective
-
-PRs have varying quality and even the best people make mistakes.
-Committers need to assess whether a PR's changes are good or not.
-To merge, at least one committer has to be confident about its quality.
-
-Committers typically assess three aspects:
-
-1. Whether the change's intention is necessary and desirable.
-2. Whether the code quality of your changes is good.
-3. Whether the produced artifacts are good.
-
-To get your PR merged quickly and smoothly, you should help convince committers in these aspects.
-
-### How to help committers assess your PR
-
-It's best to explain *why* you've made your change, because guessing the intention is not always possible.
-This does not apply to trivial changes like version updates, because the intention is obvious.
-For more nuanced changes or even major version upgrades, it helps if you explain the background behind your change.
-For example, if you're adding a package, explain what it is and why it should be in Nixpkgs.
-This goes hand in hand with [Writing good commit messages](#writing-good-commit-messages).
-
-To show the quality of your code, you should focus on making it *reviewable*.
-First, take a look at your code changes yourself and try to put yourself into the shoes of someone who didn't just write that code.
-Would you immediately know what the code does or why it is needed by glancing at it?
-If not, reviewers will notice this and will ask you to clarify the code by refactoring it and/or adding code comments.
-Doing this preemptively can save a lot of time.
-Doing multiple unrelated changes in a single commit can become hard to review quickly.
-Thus, consider multiple atomic commits to tell the story of your change.
-There is a balance to strike however: over-fragmentation causes friction.
-
-The artifacts are the hardest to assess because PRs touch all sorts of components: applications, libraries, NixOS modules, editor plugins and many other things.
-Any individual committer can only really assess components that they themselves know how to use.
-Yet, they must still be convinced somehow.
-There isn't a good generic solution to this but there are some ways to ease it:
-
-- Provide smoke tests that can be run without much research or setup.
-
-  Committers usually don't have the time or interest to learn how your component works and how they could test its functionality.
-  Try to provide a quick guide on how to use it in a meaningful way or a ready-made command that demonstrates that it works as expected.
-  The committer can use this to convince themselves that your change is good.
-  If it can be automated, you could even turn this into an automated NixOS test which reviewers could simply run.
-
-- Invite other users of the component to try it out and report their findings.
-
-  Seeing other users testing the changes and having it work for them can convince committers, too.
-
-- Describe what you have done to test your PR.
-
-  It also helps, if you can additionally show that you have done sufficient quality assurance on your changes.
-
-- Become a maintainer of the component.
-
-  Listed maintainers generally receive more trust when it comes to changes to their maintained components.
-
-Even if you adhere to all of these recommendations, it is still quite possible for your PR to be forgotten or abandoned by any given committer.
-Please remain mindful of them doing this work on their own volition and unpaid in their free time and therefore [owing you nothing](https://mikemcquaid.com/open-source-maintainers-owe-you-nothing/).
-Causing a stink in such a situation is a surefire way to get any other potential committer to not want to look at your PR either.
-Ask them nicely whether they still intend to review your PR and find yourself another committer to look at your PR if not.
-
-### How can I get a committer to look at my PR?
-
-- Improve skimmability: use a simple descriptive PR title outlining _what_ is done and _why_.
-  Details go in commit messages.
-- Improve discoverability: apply all relevant labels, tick all relevant PR body checkboxes.
-- Wait.
-  Reviewers frequently browse open PRs and may happen to run across yours and take a look.
-- Get non-committers to review/approve.
-  Many committers filter open PRs for low-hanging fruit that have already been reviewed.
-- [@-mention](https://github.blog/news-insights/mention-somebody-they-re-notified/) someone and ask them nicely.
-- Post in one of the channels made for this purpose if there has been no activity for at least one week:
-  - The current "PRs ready for review" or "PRs already reviewed" threads in the [NixOS Discourse](https://discourse.nixos.org/c/dev/14).
-  - The [Nixpkgs Review Requests Matrix room](https://matrix.to/#/#review-requests:nixos.org).
-  - Similar threads/rooms in unofficial NixOS spaces, such as Discord.
-
-### CI failed or got stuck on my PR, what do I do?
-
-First, ensure that the failure is actually related to your change.
-Sometimes, the CI system simply has a hiccup or the check was broken by someone else before.
-Read through the error message; it's usually quite easy to tell whether it is caused by changes to the component you touched.
-If it is indeed caused by your change, try to fix it.
-Don't be afraid of asking for advice if you're uncertain how to do that, others might have fixed such issues already and can help you out.
-Your PR will not be merged while CI is still failing.
-
-ofborg builds can often get stuck, particularly in PRs targeting `staging` and in builders for the Darwin platform.
-Reviewers will know how to handle them or when to ignore them.
-Don't worry about it.
-However, if there is a build failure and it was caused by your change, you need to investigate it.
-If ofborg reveals the build to be broken on a platform that you don't have access to, consider setting your package's `meta.broken`, `meta.badPlatforms` or `meta.platforms` accordingly.
-
-When in any doubt, please ask via comments or through one of the help channels.
-
-## I received a review, how do I get it over the finish line?
-
-Most likely, a reviewer wants you to change a few things or requires further input.
-
-A reviewer may have taken a look at the code and it looked good to them ("Diff LGTM"), but they still need to be convinced of the artifact's quality.
-They might also be waiting on input from other users or maintainers on whether the intention and direction of your PR makes sense.
-If you know of people who could help clarify any of this, please bring the PR to their attention.
-The current state of the PR is frequently not clearly communicated, so please don't hesitate to ask about it if it's unclear to you.
-
-It's also possible for the reviewer to not be convinced that your PR is necessary or that the method you've chosen is the right one.
-
-Please explain your intentions and reasoning to the committer in such a case.
-There may be constraints you had to work with which they're not aware of or qualities of your approach that they didn't immediately notice.
-If these weren't clear to the reviewer, that's a good sign you should explain them in your commit message or code comments!
-
-There are some further pitfalls and realities to be aware of:
-
-### Aim to reduce cycles
-
-Be prepared for it to take a while for the reviewer to get back to you after you respond.
-This is simply the reality of projects at the scale of Nixpkgs.
-As such, make sure to respond to _all_ feedback at once.
-It wastes everyone's time to wait for a couple of days just to have the reviewer need to remind you to address something they asked for.
-
-### A reviewer requested a bunch of insubstantial changes
-
-The people involved in Nixpkgs care about code quality.
-Once in Nixpkgs, the code needs to be maintained for many years to come.
-Therefore, you will likely be asked to do something different or adhere to a standard.
-
-Sometimes however, they also care a bit too much and may ask you to adhere to a personal preference of theirs.
-It's not always easy to tell whether or not the requested changes must be addressed.
-Sometimes, another reviewer may even have a _conflicting_ opinion on some points.
-
-It is convention to mark review comments that are not required to merge as nitpicks, but this is not always followed.
-As the author, you should still take a look at these, as they will often reveal best practices and unwritten rules.
-Those usually have good reasons behind them and you may want to pick them up as well.
-
-Please keep in mind that reviewers always mean well.
-Their intent is not to denounce your code, they want your code to be as good as it can be.
-Through their experience, they may also take notice of a seemingly insignificant issue that has caused problems before.
-
-Sometimes however, they can also get a bit carried away and become too perfectionistic.
-If you feel some of the requests are unreasonable, out of scope, or merely a matter of personal preference, try to nicely ask the reviewers whether these requests are *critical* to the PR's success.
-
-While we do have a set of [official standards for the Nix community](https://github.com/NixOS/rfcs), we don't have standards for everything and there are often multiple valid ways to achieve the same goal.
-Unless there are standards forbidding the patterns used in your code or there are serious technical, maintainability or readability issues with your code, you can disregard these requests.
-Please communicate this clearly though; a simple "I prefer it this way and see no major issue maintaining it" can save a lot of arguing.
-
-If you are unsure about some change requests, please ask reviewers *why* they requested them.
-This will usually reveal how important they deem it to be and will help educate you about standards, best practices, unwritten rules as well as preferences people have and why.
-
-Some committers have stronger opinions on some things and may not want to merge your PR if you don't follow their requests.
-It is totally fine to get yourself a second or third opinion in such a case.
-
-### Committers work on a push-basis
-
-It's possible for you to get a review but nothing happens afterwards, even if you respond to review comments.
-A committer not following up on your PR does not necessarily mean they're disinterested, they may have simply had other circumstances preventing them from doing so.
-
-Committers typically handle many PRs at the same time and it is not realistic for them to keep up with all of them immediately.
-If someone approved and didn't merge a few days later, they most likely just forgot.
-
-Please see it as your responsibility to actively remind reviewers of your open PRs.
-
-The easiest way to do so is to notify them via GitHub.
-GitHub notifies people involved, whenever you add a comment or push to your PR or re-request their review.
-Doing any of that will get their attention again.
-Everyone deserves proper attention, and yes, that includes you!
-However, please be mindful that committers can sadly not always give everyone the attention they deserve.
-
-It may very well be the case that you have to do this every time you need the committer to follow up upon your PR.
-Again, this is a community project so please be mindful of people's circumstances here; be nice when requesting reviews again.
-
-It may also be the case that the committer has lost interest or isn't familiar enough with the component you're touching to be comfortable to merge.
-They will likely not immediately state that fact, so please ask for clarification and don't hesitate to find yourself another committer to take a look.
-
-### Nothing helped
-
-If you followed these guidelines but still got no results or if you feel that you have been wronged, please explicitly reach out to the greater community.
-
-The [NixOS Discourse](https://discourse.nixos.org) is a great place to do this, as it has historically been the asynchronous medium with the greatest concentration of committers and other people who are involved in Nixpkgs.
-There is a dedicated discourse thread [PRs in distress](https://discourse.nixos.org/t/prs-in-distress/3604) where you can link your PR, if everything else fails.
-The [Nixpkgs / NixOS contributions Matrix channel](https://matrix.to/#/#dev:nixos.org) is the best synchronous channel with the same qualities.
-
-Please reserve these for cases where you've made a serious effort in trying to get the attention of multiple active committers and provided realistic means for them to assess your PR's quality.
-As mentioned previously, it is unfortunately perfectly normal for a PR to sit around for weeks.
-
-Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
-Honking in a traffic jam will not make you go any faster.
+*For details on commercial licensing, see [COMMERCIAL-LICENSE.md](./COMMERCIAL-LICENSE.md).*
\ No newline at end of file
diff --git a/LICENSE b/LICENSE
new file mode 100644
index 000000000000..0ad25db4bd1d
--- /dev/null
+++ b/LICENSE
@@ -0,0 +1,661 @@
+                    GNU AFFERO GENERAL PUBLIC LICENSE
+                       Version 3, 19 November 2007
+
+ Copyright (C) 2007 Free Software Foundation, Inc. <https://fsf.org/>
+ Everyone is permitted to copy and distribute verbatim copies
+ of this license document, but changing it is not allowed.
+
+                            Preamble
+
+  The GNU Affero General Public License is a free, copyleft license for
+software and other kinds of works, specifically designed to ensure
+cooperation with the community in the case of network server software.
+
+  The licenses for most software and other practical works are designed
+to take away your freedom to share and change the works.  By contrast,
+our General Public Licenses are intended to guarantee your freedom to
+share and change all versions of a program--to make sure it remains free
+software for all its users.
+
+  When we speak of free software, we are referring to freedom, not
+price.  Our General Public Licenses are designed to make sure that you
+have the freedom to distribute copies of free software (and charge for
+them if you wish), that you receive source code or can get it if you
+want it, that you can change the software or use pieces of it in new
+free programs, and that you know you can do these things.
+
+  Developers that use our General Public Licenses protect your rights
+with two steps: (1) assert copyright on the software, and (2) offer
+you this License which gives you legal permission to copy, distribute
+and/or modify the software.
+
+  A secondary benefit of defending all users' freedom is that
+improvements made in alternate versions of the program, if they
+receive widespread use, become available for other developers to
+incorporate.  Many developers of free software are heartened and
+encouraged by the resulting cooperation.  However, in the case of
+software used on network servers, this result may fail to come about.
+The GNU General Public License permits making a modified version and
+letting the public access it on a server without ever releasing its
+source code to the public.
+
+  The GNU Affero General Public License is designed specifically to
+ensure that, in such cases, the modified source code becomes available
+to the community.  It requires the operator of a network server to
+provide the source code of the modified version running there to the
+users of that server.  Therefore, public use of a modified version, on
+a publicly accessible server, gives the public access to the source
+code of the modified version.
+
+  An older license, called the Affero General Public License and
+published by Affero, was designed to accomplish similar goals.  This is
+a different license, not a version of the Affero GPL, but Affero has
+released a new version of the Affero GPL which permits relicensing under
+this license.
+
+  The precise terms and conditions for copying, distribution and
+modification follow.
+
+                       TERMS AND CONDITIONS
+
+  0. Definitions.
+
+  "This License" refers to version 3 of the GNU Affero General Public License.
+
+  "Copyright" also means copyright-like laws that apply to other kinds of
+works, such as semiconductor masks.
+
+  "The Program" refers to any copyrightable work licensed under this
+License.  Each licensee is addressed as "you".  "Licensees" and
+"recipients" may be individuals or organizations.
+
+  To "modify" a work means to copy from or adapt all or part of the work
+in a fashion requiring copyright permission, other than the making of an
+exact copy.  The resulting work is called a "modified version" of the
+earlier work or a work "based on" the earlier work.
+
+  A "covered work" means either the unmodified Program or a work based
+on the Program.
+
+  To "propagate" a work means to do anything with it that, without
+permission, would make you directly or secondarily liable for
+infringement under applicable copyright law, except executing it on a
+computer or modifying a private copy.  Propagation includes copying,
+distribution (with or without modification), making available to the
+public, and in some countries other activities as well.
+
+  To "convey" a work means any kind of propagation that enables other
+parties to make or receive copies.  Mere interaction with a user through
+a computer network, with no transfer of a copy, is not conveying.
+
+  An interactive user interface displays "Appropriate Legal Notices"
+to the extent that it includes a convenient and prominently visible
+feature that (1) displays an appropriate copyright notice, and (2)
+tells the user that there is no warranty for the work (except to the
+extent that warranties are provided), that licensees may convey the
+work under this License, and how to view a copy of this License.  If
+the interface presents a list of user commands or options, such as a
+menu, a prominent item in the list meets this criterion.
+
+  1. Source Code.
+
+  The "source code" for a work means the preferred form of the work
+for making modifications to it.  "Object code" means any non-source
+form of a work.
+
+  A "Standard Interface" means an interface that either is an official
+standard defined by a recognized standards body, or, in the case of
+interfaces specified for a particular programming language, one that
+is widely used among developers working in that language.
+
+  The "System Libraries" of an executable work include anything, other
+than the work as a whole, that (a) is included in the normal form of
+packaging a Major Component, but which is not part of that Major
+Component, and (b) serves only to enable use of the work with that
+Major Component, or to implement a Standard Interface for which an
+implementation is available to the public in source code form.  A
+"Major Component", in this context, means a major essential component
+(kernel, window system, and so on) of the specific operating system
+(if any) on which the executable work runs, or a compiler used to
+produce the work, or an object code interpreter used to run it.
+
+  The "Corresponding Source" for a work in object code form means all
+the source code needed to generate, install, and (for an executable
+work) run the object code and to modify the work, including scripts to
+control those activities.  However, it does not include the work's
+System Libraries, or general-purpose tools or generally available free
+programs which are used unmodified in performing those activities but
+which are not part of the work.  For example, Corresponding Source
+includes interface definition files associated with source files for
+the work, and the source code for shared libraries and dynamically
+linked subprograms that the work is specifically designed to require,
+such as by intimate data communication or control flow between those
+subprograms and other parts of the work.
+
+  The Corresponding Source need not include anything that users
+can regenerate automatically from other parts of the Corresponding
+Source.
+
+  The Corresponding Source for a work in source code form is that
+same work.
+
+  2. Basic Permissions.
+
+  All rights granted under this License are granted for the term of
+copyright on the Program, and are irrevocable provided the stated
+conditions are met.  This License explicitly affirms your unlimited
+permission to run the unmodified Program.  The output from running a
+covered work is covered by this License only if the output, given its
+content, constitutes a covered work.  This License acknowledges your
+rights of fair use or other equivalent, as provided by copyright law.
+
+  You may make, run and propagate covered works that you do not
+convey, without conditions so long as your license otherwise remains
+in force.  You may convey covered works to others for the sole purpose
+of having them make modifications exclusively for you, or provide you
+with facilities for running those works, provided that you comply with
+the terms of this License in conveying all material for which you do
+not control copyright.  Those thus making or running the covered works
+for you must do so exclusively on your behalf, under your direction
+and control, on terms that prohibit them from making any copies of
+your copyrighted material outside their relationship with you.
+
+  Conveying under any other circumstances is permitted solely under
+the conditions stated below.  Sublicensing is not allowed; section 10
+makes it unnecessary.
+
+  3. Protecting Users' Legal Rights From Anti-Circumvention Law.
+
+  No covered work shall be deemed part of an effective technological
+measure under any applicable law fulfilling obligations under article
+11 of the WIPO copyright treaty adopted on 20 December 1996, or
+similar laws prohibiting or restricting circumvention of such
+measures.
+
+  When you convey a covered work, you waive any legal power to forbid
+circumvention of technological measures to the extent such circumvention
+is effected by exercising rights under this License with respect to
+the covered work, and you disclaim any intention to limit operation or
+modification of the work as a means of enforcing, against the work's
+users, your or third parties' legal rights to forbid circumvention of
+technological measures.
+
+  4. Conveying Verbatim Copies.
+
+  You may convey verbatim copies of the Program's source code as you
+receive it, in any medium, provided that you conspicuously and
+appropriately publish on each copy an appropriate copyright notice;
+keep intact all notices stating that this License and any
+non-permissive terms added in accord with section 7 apply to the code;
+keep intact all notices of the absence of any warranty; and give all
+recipients a copy of this License along with the Program.
+
+  You may charge any price or no price for each copy that you convey,
+and you may offer support or warranty protection for a fee.
+
+  5. Conveying Modified Source Versions.
+
+  You may convey a work based on the Program, or the modifications to
+produce it from the Program, in the form of source code under the
+terms of section 4, provided that you also meet all of these conditions:
+
+    a) The work must carry prominent notices stating that you modified
+    it, and giving a relevant date.
+
+    b) The work must carry prominent notices stating that it is
+    released under this License and any conditions added under section
+    7.  This requirement modifies the requirement in section 4 to
+    "keep intact all notices".
+
+    c) You must license the entire work, as a whole, under this
+    License to anyone who comes into possession of a copy.  This
+    License will therefore apply, along with any applicable section 7
+    additional terms, to the whole of the work, and all its parts,
+    regardless of how they are packaged.  This License gives no
+    permission to license the work in any other way, but it does not
+    invalidate such permission if you have separately received it.
+
+    d) If the work has interactive user interfaces, each must display
+    Appropriate Legal Notices; however, if the Program has interactive
+    interfaces that do not display Appropriate Legal Notices, your
+    work need not make them do so.
+
+  A compilation of a covered work with other separate and independent
+works, which are not by their nature extensions of the covered work,
+and which are not combined with it such as to form a larger program,
+in or on a volume of a storage or distribution medium, is called an
+"aggregate" if the compilation and its resulting copyright are not
+used to limit the access or legal rights of the compilation's users
+beyond what the individual works permit.  Inclusion of a covered work
+in an aggregate does not cause this License to apply to the other
+parts of the aggregate.
+
+  6. Conveying Non-Source Forms.
+
+  You may convey a covered work in object code form under the terms
+of sections 4 and 5, provided that you also convey the
+machine-readable Corresponding Source under the terms of this License,
+in one of these ways:
+
+    a) Convey the object code in, or embodied in, a physical product
+    (including a physical distribution medium), accompanied by the
+    Corresponding Source fixed on a durable physical medium
+    customarily used for software interchange.
+
+    b) Convey the object code in, or embodied in, a physical product
+    (including a physical distribution medium), accompanied by a
+    written offer, valid for at least three years and valid for as
+    long as you offer spare parts or customer support for that product
+    model, to give anyone who possesses the object code either (1) a
+    copy of the Corresponding Source for all the software in the
+    product that is covered by this License, on a durable physical
+    medium customarily used for software interchange, for a price no
+    more than your reasonable cost of physically performing this
+    conveying of source, or (2) access to copy the
+    Corresponding Source from a network server at no charge.
+
+    c) Convey individual copies of the object code with a copy of the
+    written offer to provide the Corresponding Source.  This
+    alternative is allowed only occasionally and noncommercially, and
+    only if you received the object code with such an offer, in accord
+    with subsection 6b.
+
+    d) Convey the object code by offering access from a designated
+    place (gratis or for a charge), and offer equivalent access to the
+    Corresponding Source in the same way through the same place at no
+    further charge.  You need not require recipients to copy the
+    Corresponding Source along with the object code.  If the place to
+    copy the object code is a network server, the Corresponding Source
+    may be on a different server (operated by you or a third party)
+    that supports equivalent copying facilities, provided you maintain
+    clear directions next to the object code saying where to find the
+    Corresponding Source.  Regardless of what server hosts the
+    Corresponding Source, you remain obligated to ensure that it is
+    available for as long as needed to satisfy these requirements.
+
+    e) Convey the object code using peer-to-peer transmission, provided
+    you inform other peers where the object code and Corresponding
+    Source of the work are being offered to the general public at no
+    charge under subsection 6d.
+
+  A separable portion of the object code, whose source code is excluded
+from the Corresponding Source as a System Library, need not be
+included in conveying the object code work.
+
+  A "User Product" is either (1) a "consumer product", which means any
+tangible personal property which is normally used for personal, family,
+or household purposes, or (2) anything designed or sold for incorporation
+into a dwelling.  In determining whether a product is a consumer product,
+doubtful cases shall be resolved in favor of coverage.  For a particular
+product received by a particular user, "normally used" refers to a
+typical or common use of that class of product, regardless of the status
+of the particular user or of the way in which the particular user
+actually uses, or expects or is expected to use, the product.  A product
+is a consumer product regardless of whether the product has substantial
+commercial, industrial or non-consumer uses, unless such uses represent
+the only significant mode of use of the product.
+
+  "Installation Information" for a User Product means any methods,
+procedures, authorization keys, or other information required to install
+and execute modified versions of a covered work in that User Product from
+a modified version of its Corresponding Source.  The information must
+suffice to ensure that the continued functioning of the modified object
+code is in no case prevented or interfered with solely because
+modification has been made.
+
+  If you convey an object code work under this section in, or with, or
+specifically for use in, a User Product, and the conveying occurs as
+part of a transaction in which the right of possession and use of the
+User Product is transferred to the recipient in perpetuity or for a
+fixed term (regardless of how the transaction is characterized), the
+Corresponding Source conveyed under this section must be accompanied
+by the Installation Information.  But this requirement does not apply
+if neither you nor any third party retains the ability to install
+modified object code on the User Product (for example, the work has
+been installed in ROM).
+
+  The requirement to provide Installation Information does not include a
+requirement to continue to provide support service, warranty, or updates
+for a work that has been modified or installed by the recipient, or for
+the User Product in which it has been modified or installed.  Access to a
+network may be denied when the modification itself materially and
+adversely affects the operation of the network or violates the rules and
+protocols for communication across the network.
+
+  Corresponding Source conveyed, and Installation Information provided,
+in accord with this section must be in a format that is publicly
+documented (and with an implementation available to the public in
+source code form), and must require no special password or key for
+unpacking, reading or copying.
+
+  7. Additional Terms.
+
+  "Additional permissions" are terms that supplement the terms of this
+License by making exceptions from one or more of its conditions.
+Additional permissions that are applicable to the entire Program shall
+be treated as though they were included in this License, to the extent
+that they are valid under applicable law.  If additional permissions
+apply only to part of the Program, that part may be used separately
+under those permissions, but the entire Program remains governed by
+this License without regard to the additional permissions.
+
+  When you convey a copy of a covered work, you may at your option
+remove any additional permissions from that copy, or from any part of
+it.  (Additional permissions may be written to require their own
+removal in certain cases when you modify the work.)  You may place
+additional permissions on material, added by you to a covered work,
+for which you have or can give appropriate copyright permission.
+
+  Notwithstanding any other provision of this License, for material you
+add to a covered work, you may (if authorized by the copyright holders of
+that material) supplement the terms of this License with terms:
+
+    a) Disclaiming warranty or limiting liability differently from the
+    terms of sections 15 and 16 of this License; or
+
+    b) Requiring preservation of specified reasonable legal notices or
+    author attributions in that material or in the Appropriate Legal
+    Notices displayed by works containing it; or
+
+    c) Prohibiting misrepresentation of the origin of that material, or
+    requiring that modified versions of such material be marked in
+    reasonable ways as different from the original version; or
+
+    d) Limiting the use for publicity purposes of names of licensors or
+    authors of the material; or
+
+    e) Declining to grant rights under trademark law for use of some
+    trade names, trademarks, or service marks; or
+
+    f) Requiring indemnification of licensors and authors of that
+    material by anyone who conveys the material (or modified versions of
+    it) with contractual assumptions of liability to the recipient, for
+    any liability that these contractual assumptions directly impose on
+    those licensors and authors.
+
+  All other non-permissive additional terms are considered "further
+restrictions" within the meaning of section 10.  If the Program as you
+received it, or any part of it, contains a notice stating that it is
+governed by this License along with a term that is a further
+restriction, you may remove that term.  If a license document contains
+a further restriction but permits relicensing or conveying under this
+License, you may add to a covered work material governed by the terms
+of that license document, provided that the further restriction does
+not survive such relicensing or conveying.
+
+  If you add terms to a covered work in accord with this section, you
+must place, in the relevant source files, a statement of the
+additional terms that apply to those files, or a notice indicating
+where to find the applicable terms.
+
+  Additional terms, permissive or non-permissive, may be stated in the
+form of a separately written license, or stated as exceptions;
+the above requirements apply either way.
+
+  8. Termination.
+
+  You may not propagate or modify a covered work except as expressly
+provided under this License.  Any attempt otherwise to propagate or
+modify it is void, and will automatically terminate your rights under
+this License (including any patent licenses granted under the third
+paragraph of section 11).
+
+  However, if you cease all violation of this License, then your
+license from a particular copyright holder is reinstated (a)
+provisionally, unless and until the copyright holder explicitly and
+finally terminates your license, and (b) permanently, if the copyright
+holder fails to notify you of the violation by some reasonable means
+prior to 60 days after the cessation.
+
+  Moreover, your license from a particular copyright holder is
+reinstated permanently if the copyright holder notifies you of the
+violation by some reasonable means, this is the first time you have
+received notice of violation of this License (for any work) from that
+copyright holder, and you cure the violation prior to 30 days after
+your receipt of the notice.
+
+  Termination of your rights under this section does not terminate the
+licenses of parties who have received copies or rights from you under
+this License.  If your rights have been terminated and not permanently
+reinstated, you do not qualify to receive new licenses for the same
+material under section 10.
+
+  9. Acceptance Not Required for Having Copies.
+
+  You are not required to accept this License in order to receive or
+run a copy of the Program.  Ancillary propagation of a covered work
+occurring solely as a consequence of using peer-to-peer transmission
+to receive a copy likewise does not require acceptance.  However,
+nothing other than this License grants you permission to propagate or
+modify any covered work.  These actions infringe copyright if you do
+not accept this License.  Therefore, by modifying or propagating a
+covered work, you indicate your acceptance of this License to do so.
+
+  10. Automatic Licensing of Downstream Recipients.
+
+  Each time you convey a covered work, the recipient automatically
+receives a license from the original licensors, to run, modify and
+propagate that work, subject to this License.  You are not responsible
+for enforcing compliance by third parties with this License.
+
+  An "entity transaction" is a transaction transferring control of an
+organization, or substantially all assets of one, or subdividing an
+organization, or merging organizations.  If propagation of a covered
+work results from an entity transaction, each party to that
+transaction who receives a copy of the work also receives whatever
+licenses to the work the party's predecessor in interest had or could
+give under the previous paragraph, plus a right to possession of the
+Corresponding Source of the work from the predecessor in interest, if
+the predecessor has it or can get it with reasonable efforts.
+
+  You may not impose any further restrictions on the exercise of the
+rights granted or affirmed under this License.  For example, you may
+not impose a license fee, royalty, or other charge for exercise of
+rights granted under this License, and you may not initiate litigation
+(including a cross-claim or counterclaim in a lawsuit) alleging that
+any patent claim is infringed by making, using, selling, offering for
+sale, or importing the Program or any portion of it.
+
+  11. Patents.
+
+  A "contributor" is a copyright holder who authorizes use under this
+License of the Program or a work on which the Program is based.  The
+work thus licensed is called the contributor's "contributor version".
+
+  A contributor's "essential patent claims" are all patent claims
+owned or controlled by the contributor, whether already acquired or
+hereafter acquired, that would be infringed by some manner, permitted
+by this License, of making, using, or selling its contributor version,
+but do not include claims that would be infringed only as a
+consequence of further modification of the contributor version.  For
+purposes of this definition, "control" includes the right to grant
+patent sublicenses in a manner consistent with the requirements of
+this License.
+
+  Each contributor grants you a non-exclusive, worldwide, royalty-free
+patent license under the contributor's essential patent claims, to
+make, use, sell, offer for sale, import and otherwise run, modify and
+propagate the contents of its contributor version.
+
+  In the following three paragraphs, a "patent license" is any express
+agreement or commitment, however denominated, not to enforce a patent
+(such as an express permission to practice a patent or covenant not to
+sue for patent infringement).  To "grant" such a patent license to a
+party means to make such an agreement or commitment not to enforce a
+patent against the party.
+
+  If you convey a covered work, knowingly relying on a patent license,
+and the Corresponding Source of the work is not available for anyone
+to copy, free of charge and under the terms of this License, through a
+publicly available network server or other readily accessible means,
+then you must either (1) cause the Corresponding Source to be so
+available, or (2) arrange to deprive yourself of the benefit of the
+patent license for this particular work, or (3) arrange, in a manner
+consistent with the requirements of this License, to extend the patent
+license to downstream recipients.  "Knowingly relying" means you have
+actual knowledge that, but for the patent license, your conveying the
+covered work in a country, or your recipient's use of the covered work
+in a country, would infringe one or more identifiable patents in that
+country that you have reason to believe are valid.
+
+  If, pursuant to or in connection with a single transaction or
+arrangement, you convey, or propagate by procuring conveyance of, a
+covered work, and grant a patent license to some of the parties
+receiving the covered work authorizing them to use, propagate, modify
+or convey a specific copy of the covered work, then the patent license
+you grant is automatically extended to all recipients of the covered
+work and works based on it.
+
+  A patent license is "discriminatory" if it does not include within
+the scope of its coverage, prohibits the exercise of, or is
+conditioned on the non-exercise of one or more of the rights that are
+specifically granted under this License.  You may not convey a covered
+work if you are a party to an arrangement with a third party that is
+in the business of distributing software, under which you make payment
+to the third party based on the extent of your activity of conveying
+the work, and under which the third party grants, to any of the
+parties who would receive the covered work from you, a discriminatory
+patent license (a) in connection with copies of the covered work
+conveyed by you (or copies made from those copies), or (b) primarily
+for and in connection with specific products or compilations that
+contain the covered work, unless you entered into that arrangement,
+or that patent license was granted, prior to 28 March 2007.
+
+  Nothing in this License shall be construed as excluding or limiting
+any implied license or other defenses to infringement that may
+otherwise be available to you under applicable patent law.
+
+  12. No Surrender of Others' Freedom.
+
+  If conditions are imposed on you (whether by court order, agreement or
+otherwise) that contradict the conditions of this License, they do not
+excuse you from the conditions of this License.  If you cannot convey a
+covered work so as to satisfy simultaneously your obligations under this
+License and any other pertinent obligations, then as a consequence you may
+not convey it at all.  For example, if you agree to terms that obligate you
+to collect a royalty for further conveying from those to whom you convey
+the Program, the only way you could satisfy both those terms and this
+License would be to refrain entirely from conveying the Program.
+
+  13. Remote Network Interaction; Use with the GNU General Public License.
+
+  Notwithstanding any other provision of this License, if you modify the
+Program, your modified version must prominently offer all users
+interacting with it remotely through a computer network (if your version
+supports such interaction) an opportunity to receive the Corresponding
+Source of your version by providing access to the Corresponding Source
+from a network server at no charge, through some standard or customary
+means of facilitating copying of software.  This Corresponding Source
+shall include the Corresponding Source for any work covered by version 3
+of the GNU General Public License that is incorporated pursuant to the
+following paragraph.
+
+  Notwithstanding any other provision of this License, you have
+permission to link or combine any covered work with a work licensed
+under version 3 of the GNU General Public License into a single
+combined work, and to convey the resulting work.  The terms of this
+License will continue to apply to the part which is the covered work,
+but the work with which it is combined will remain governed by version
+3 of the GNU General Public License.
+
+  14. Revised Versions of this License.
+
+  The Free Software Foundation may publish revised and/or new versions of
+the GNU Affero General Public License from time to time.  Such new versions
+will be similar in spirit to the present version, but may differ in detail to
+address new problems or concerns.
+
+  Each version is given a distinguishing version number.  If the
+Program specifies that a certain numbered version of the GNU Affero General
+Public License "or any later version" applies to it, you have the
+option of following the terms and conditions either of that numbered
+version or of any later version published by the Free Software
+Foundation.  If the Program does not specify a version number of the
+GNU Affero General Public License, you may choose any version ever published
+by the Free Software Foundation.
+
+  If the Program specifies that a proxy can decide which future
+versions of the GNU Affero General Public License can be used, that proxy's
+public statement of acceptance of a version permanently authorizes you
+to choose that version for the Program.
+
+  Later license versions may give you additional or different
+permissions.  However, no additional obligations are imposed on any
+author or copyright holder as a result of your choosing to follow a
+later version.
+
+  15. Disclaimer of Warranty.
+
+  THERE IS NO WARRANTY FOR THE PROGRAM, TO THE EXTENT PERMITTED BY
+APPLICABLE LAW.  EXCEPT WHEN OTHERWISE STATED IN WRITING THE COPYRIGHT
+HOLDERS AND/OR OTHER PARTIES PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY
+OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING, BUT NOT LIMITED TO,
+THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
+PURPOSE.  THE ENTIRE RISK AS TO THE QUALITY AND PERFORMANCE OF THE PROGRAM
+IS WITH YOU.  SHOULD THE PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF
+ALL NECESSARY SERVICING, REPAIR OR CORRECTION.
+
+  16. Limitation of Liability.
+
+  IN NO EVENT UNLESS REQUIRED BY APPLICABLE LAW OR AGREED TO IN WRITING
+WILL ANY COPYRIGHT HOLDER, OR ANY OTHER PARTY WHO MODIFIES AND/OR CONVEYS
+THE PROGRAM AS PERMITTED ABOVE, BE LIABLE TO YOU FOR DAMAGES, INCLUDING ANY
+GENERAL, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF THE
+USE OR INABILITY TO USE THE PROGRAM (INCLUDING BUT NOT LIMITED TO LOSS OF
+DATA OR DATA BEING RENDERED INACCURATE OR LOSSES SUSTAINED BY YOU OR THIRD
+PARTIES OR A FAILURE OF THE PROGRAM TO OPERATE WITH ANY OTHER PROGRAMS),
+EVEN IF SUCH HOLDER OR OTHER PARTY HAS BEEN ADVISED OF THE POSSIBILITY OF
+SUCH DAMAGES.
+
+  17. Interpretation of Sections 15 and 16.
+
+  If the disclaimer of warranty and limitation of liability provided
+above cannot be given local legal effect according to their terms,
+reviewing courts shall apply local law that most closely approximates
+an absolute waiver of all civil liability in connection with the
+Program, unless a warranty or assumption of liability accompanies a
+copy of the Program in return for a fee.
+
+                     END OF TERMS AND CONDITIONS
+
+            How to Apply These Terms to Your New Programs
+
+  If you develop a new program, and you want it to be of the greatest
+possible use to the public, the best way to achieve this is to make it
+free software which everyone can redistribute and change under these terms.
+
+  To do so, attach the following notices to the program.  It is safest
+to attach them to the start of each source file to most effectively
+state the exclusion of warranty; and each file should have at least
+the "copyright" line and a pointer to where the full notice is found.
+
+    <one line to give the program's name and a brief idea of what it does.>
+    Copyright (C) <year>  <name of author>
+
+    This program is free software: you can redistribute it and/or modify
+    it under the terms of the GNU Affero General Public License as published
+    by the Free Software Foundation, either version 3 of the License, or
+    (at your option) any later version.
+
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+    GNU Affero General Public License for more details.
+
+    You should have received a copy of the GNU Affero General Public License
+    along with this program.  If not, see <https://www.gnu.org/licenses/>.
+
+Also add information on how to contact you by electronic and paper mail.
+
+  If your software can interact with users remotely through a computer
+network, you should also make sure that it provides a way for users to
+get its source.  For example, if your program is a web application, its
+interface could display a "Source" link that leads users to an archive
+of the code.  There are many ways you could offer source, and different
+solutions will be better for different programs; see section 13 for the
+specific requirements.
+
+  You should also get your employer (if you work as a programmer) or school,
+if any, to sign a "copyright disclaimer" for the program, if necessary.
+For more information on this, and how to apply and follow the GNU AGPL, see
+<https://www.gnu.org/licenses/>.
