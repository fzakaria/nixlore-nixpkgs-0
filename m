From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: add trusted maintainers
Date: Sun, 02 Nov 2025 10:50:55 +0000
Message-ID: <457770.patch.ebd21f3fb4c5@nixpkgs.nixlore.dev>
In-Reply-To: <457770@nixpkgs.nixlore.dev>
References: <457770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457770/commits/ebd21f3fb4c55d4cd5a9737635b74c1ef1618092
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces the concept of "trusted maintainers", which are similar
to "scoped committers". They can merge changes from any contributor, as
long as these are scoped to the packages the TM maintains. Basic
criteria like by-name apply as well, of course.

It also allows the reverse flow, where a PR created by a trusted
maintainer can be merged by a regular maintainer of that package.

More elaborated checks for rebuild counts were intentionally left out,
because it is already the case that regular maintainers can merge
potentially breaking updates to load-bearing packages. To help *all*
maintainers deal with the fallout of such a merge, the merge-bot should
be extended to support merging reverts instead. This is out of scope for
here, though.
---
 ci/README.md              |  3 +++
 ci/github-script/merge.js | 11 +++++++++++
 2 files changed, 14 insertions(+)

diff --git a/ci/README.md b/ci/README.md
index 4848805baf28..0bcb4d6fa24f 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -46,7 +46,9 @@ To ensure security and a focused utility, the bot adheres to specific limitation
 - The PR only touches packages located under `pkgs/by-name/*`.
 - The PR is either:
   - approved by a [committer][@NixOS/nixpkgs-committers].
+  - approved by a [trusted maintainer][@NixOS/nixpkgs-trusted-maintainers].
   - authored by a [committer][@NixOS/nixpkgs-committers].
+  - authored by a [trusted maintainer][@NixOS/nixpkgs-trusted-maintainers].
   - backported via label.
   - created by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
 - The user attempting to merge is a member of [@NixOS/nixpkgs-maintainers].
@@ -101,6 +103,7 @@ This script can also be run locally to print basic test cases.
 
 [@NixOS/nixpkgs-maintainers]: https://github.com/orgs/NixOS/teams/nixpkgs-maintainers
 [@NixOS/nixpkgs-committers]: https://github.com/orgs/NixOS/teams/nixpkgs-committers
+[@NixOS/nixpkgs-trusted-maintainers]: https://github.com/orgs/NixOS/teams/nixpkgs-trusted-maintainers
 [@NixOS/nixpkgs-ci]: https://github.com/orgs/NixOS/teams/nixpkgs-ci
 [@NixOS/nixpkgs-core]: https://github.com/orgs/NixOS/teams/nixpkgs-core
 [RFC 172]: https://github.com/NixOS/rfcs/pull/172
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index c738ecc950f5..17ded67a80c5 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -7,6 +7,7 @@ function runChecklist({
   pull_request,
   log,
   maintainers,
+  trusted_maintainers,
   user,
   userIsMaintainer,
 }) {
@@ -37,13 +38,20 @@ function runChecklist({
       .map(({ user }) => user.id),
   )
 
+  const trusted_eligible = trusted_maintainers.intersection(eligible)
+
   const checklist = {
     'PR targets a [development branch](https://github.com/NixOS/nixpkgs/blob/-/ci/README.md#branch-classification).':
       classify(pull_request.base.ref).type.includes('development'),
     'PR touches only packages in `pkgs/by-name/`.': allByName,
     'PR is at least one of:': {
       'Approved by a committer.': committers.intersection(approvals).size > 0,
+      'Approved by a trusted maintainer.':
+        trusted_eligible.intersection(approvals).size > 0,
       'Authored by a committer.': committers.has(pull_request.user.id),
+      'Authored by trusted maintainer.': trusted_eligible.has(
+        pull_request.user.id,
+      ),
       'Backported via label.':
         pull_request.user.login === 'nixpkgs-ci[bot]' &&
         pull_request.head.ref.startsWith('backport-'),
@@ -143,6 +151,7 @@ async function handleMerge({
     return members[team_slug]
   }
   const committers = await getTeamMembers('nixpkgs-committers')
+  const trusted_maintainers = await getTeamMembers('nixpkgs-trusted-maintainers')
 
   const files = await github.paginate(github.rest.pulls.listFiles, {
     ...context.repo,
@@ -266,6 +275,7 @@ async function handleMerge({
       pull_request,
       log,
       maintainers,
+      trusted_maintainers,
       user: comment.user,
       userIsMaintainer: await isMaintainer(comment.user.login),
     })
@@ -323,6 +333,7 @@ async function handleMerge({
     pull_request,
     log,
     maintainers,
+    trusted_maintainers,
   })
 
   // Returns a boolean, which indicates whether the PR is merge-bot eligible in principle.
