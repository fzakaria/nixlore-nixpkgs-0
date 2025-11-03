From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/merge: unify terms for authoring and creating PRs
Date: Mon, 03 Nov 2025 11:18:01 +0000
Message-ID: <458077.patch.71e57d36a212@nixpkgs.nixlore.dev>
In-Reply-To: <458077@nixpkgs.nixlore.dev>
References: <458077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458077/commits/71e57d36a21225efe304f7294cd0a2e9e1819d51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't like r-ryantm "authoring"; so I changed that to "created"
earlier. Arguably, using "opened" is more consistent with what is
actually checked and can consistently be used for both.

(cherry picked from commit 5407abeb7d4d92e1805c703f868ed4828b8167cb)
---
 ci/README.md              | 4 ++--
 ci/github-script/merge.js | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/ci/README.md b/ci/README.md
index 81ba0499bbc2..df5b196c49a4 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -46,9 +46,9 @@ To ensure security and a focused utility, the bot adheres to specific limitation
 - The PR only touches files of packages located under `pkgs/by-name/*`.
 - The PR is either:
   - approved by a [committer][@NixOS/nixpkgs-committers].
-  - authored by a [committer][@NixOS/nixpkgs-committers].
   - backported via label.
-  - created by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
+  - opened by a [committer][@NixOS/nixpkgs-committers].
+  - opened by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
 - The user attempting to merge is a member of [@NixOS/nixpkgs-maintainers].
 - The user attempting to merge is a maintainer of all packages touched by the PR.
 
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 779b5dffcab0..2265c4d377a7 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -45,11 +45,11 @@ function runChecklist({
     'PR touches only files of packages in `pkgs/by-name/`.': allByName,
     'PR is at least one of:': {
       'Approved by a committer.': committers.intersection(approvals).size > 0,
-      'Authored by a committer.': committers.has(pull_request.user.id),
       'Backported via label.':
         pull_request.user.login === 'nixpkgs-ci[bot]' &&
         pull_request.head.ref.startsWith('backport-'),
-      'Created by r-ryantm.': pull_request.user.login === 'r-ryantm',
+      'Opened by a committer.': committers.has(pull_request.user.id),
+      'Opened by r-ryantm.': pull_request.user.login === 'r-ryantm',
     },
   }
 
