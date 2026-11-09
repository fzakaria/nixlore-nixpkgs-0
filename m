From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CONTRIBUTING: do not make PR template entries a review subject
Date: Mon, 09 Nov 2026 16:27:45 +0000
Message-ID: <585559.patch.5d79af6a7c2c@nixpkgs.nixlore.dev>
In-Reply-To: <585559@nixpkgs.nixlore.dev>
References: <585559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585559/commits/5d79af6a7c2c85443c798a01756b0f6956a0f485
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The template asks contributors to "check what applies" and says the
entries are not hard requirements, but it never says what to do with
entries that cannot apply at all, such as the NixOS test entries on a
change that does not touch NixOS.

Both readings seemed to have exist until then.

- Some contributors leave every entry in place and tick nothing.
- Others prune what cannot apply so that the summary stays readable.

Nothing in our guide forbids either [1], yet someone has raised this
needs to be codified because the idea of removing things is awful.

Volunteering my precious free time for what looks like to me a fruitless
endeavor, here we are.

We state that both are fine and that neither is a merge requirement, and
tell reviewers not to spend review time on it.

[1]: It would follow that both would be permitted and reviewers may hint
or choose how to interact with the people they usually deal with.
Unfortunately…
---
 .github/PULL_REQUEST_TEMPLATE.md |  5 ++++-
 CONTRIBUTING.md                  | 13 +++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index e1bff52adb41..2c05ff0f891e 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -10,7 +10,10 @@ For new packages please briefly describe the package or provide a link to its ho
 
 <!--
 Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.
-However, please do not remove the template, even when nothing is checked!
+
+Entries that cannot apply to your change may be left unchecked or removed if your summary reads better without them, for example NixOS tests when the change does not touch NixOS.
+You are welcome and encouraged to add new entries if they are relevant to your change, e.g. stdenv or specific subsystems testing instructions.
+Please keep the section headings and do not remove the template as a whole, even when nothing is checked.
 -->
 
 - [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index d63ad02da3ed..90243da3b13f 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -137,6 +137,18 @@ Details not covered by the title and links to existing related issues should go
 
 When a PR is created, it will be pre-populated with some checkboxes.
 
+Check only the entries that describe what you actually did.
+Entries that cannot apply to your change may be left unchecked, or removed if your summary reads better without them: a change that does not touch NixOS cannot be tested with a NixOS test.
+
+Neither leaving such an entry unchecked nor removing it is a merge requirement, and [reviewers][pr-review] are asked not to make it one.
+Keep the section headings and the template itself in place, so that summaries stay comparable between pull requests.
+
+You are also welcome to add entries that are specific to your change: an `stdenv`
+change may warrant a note on the compilers and bootstrapping stages exercised,
+a bootloader change on the machines it was actually booted on. Keep such
+entries short and checkable, and explain anything longer in the summary at the
+top.
+
 #### Tested using sandboxing
 
 When sandbox builds are enabled, Nix will set up an isolated environment for each build process.
@@ -303,6 +315,7 @@ When doing a review:
 - Aim to drive the proposal to a timely conclusion.
 - Focus on the proposed changes and keep the scope narrow.
 - Help the contributor prioritise their efforts towards getting their change merged.
+- Leave the [pull request template][pr-template] alone: which entries are ticked, and whether inapplicable ones were removed, is not a merge requirement and not worth review time.
 
 If you find anything related that could be improved but is not immediately required for acceptance, consider:
 - Implementing the changes yourself in a follow-up pull request,
