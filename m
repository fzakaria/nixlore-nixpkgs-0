From: "Martin Fischer" <martin@push-f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-update: update links after move to NixOS org
Date: Fri, 02 Oct 2026 13:23:37 +0000
Message-ID: <569448.patch.a1efd4705e75@nixpkgs.nixlore.dev>
In-Reply-To: <569448@nixpkgs.nixlore.dev>
References: <569448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569448/commits/a1efd4705e75aeed1335ea0118a19aae6ef7ad1a
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf338732f2642ac90930837450941af2df32f219)
---
 ci/README.md                                  | 2 +-
 ci/github-script/merge.js                     | 2 +-
 pkgs/README.md                                | 4 ++--
 pkgs/applications/editors/eclipse/default.nix | 3 +--
 4 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/ci/README.md b/ci/README.md
index dfdf736ae711..00a2d8653515 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -48,7 +48,7 @@ To ensure security and a focused utility, the bot adheres to specific limitation
   - approved by a [committer][@NixOS/nixpkgs-committers].
   - backported via label.
   - opened by a [committer][@NixOS/nixpkgs-committers].
-  - opened by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
+  - opened by [@r-ryantm](https://nixos.github.io/nixpkgs-update/r-ryantm/).
 - The user attempting to merge is a member of [@NixOS/nixpkgs-maintainers].
 - The user attempting to merge is a maintainer of all packages touched by the PR.
 - No [committer][@NixOS/nixpkgs-committers] has an outstanding "changes requested" review.
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index e73611f4810e..98c192ae8c02 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -71,7 +71,7 @@ function runChecklist({
         pull_request.head.ref.startsWith('backport-'),
       'Opened by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
         committers.has(pull_request.user.id),
-      'Opened by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).':
+      'Opened by [@r-ryantm](https://nixos.github.io/nixpkgs-update/r-ryantm/).':
         pull_request.user.login === 'r-ryantm',
     },
     'PR is not a draft': !pull_request.draft,
diff --git a/pkgs/README.md b/pkgs/README.md
index c123f2ee6463..184f6d9b1da3 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -919,8 +919,8 @@ Nixpkgs periodically tries to update all packages that have a `passthru.updateSc
 > }
 > ```
 >
-> For simple packages, this is often enough, and will ensure that the package is updated automatically by [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update) when a new version is released.
-> The [update bot](https://nix-community.org/update-bot) runs periodically to attempt to automatically update packages, and will run `passthru.updateScript` if set.
+> For simple packages, this is often enough, and will ensure that the package is updated automatically by [`nixpkgs-update`](https://nixos.github.io/nixpkgs-update/) when a new version is released.
+> The [update bot](https://github.com/NixOS/infra/blob/main/non-critical-infra/modules/nixpkgs-update/README.md) runs periodically to attempt to automatically update packages, and will run `passthru.updateScript` if set.
 > While not strictly necessary if the project is listed on [Repology](https://repology.org), using `nix-update-script` allows the package to update via many more sources (e.g. GitHub releases).
 
 The `passthru.updateScript` attribute can contain one of the following:
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index a707927a54b4..8417d47aa3ec 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -21,8 +21,7 @@
 }:
 
 # ./update.sh fully automates updating for each quarterly release.  you can run
-# it manually, or wait for https://nix-community.github.io/nixpkgs-update/ to do
-# so.
+# it manually, or wait for nixpkgs-update to do so.
 #
 # then, to test (on x86_64):
 # for e in $(cat pkgs/applications/editors/eclipse/eclipses.json | jq '.eclipses | keys | .[] | ascii_downcase' -r); do for s in pkgs pkgsCross.aarch64-multiplatform; do echo; echo $s $e; nix-build -A ${s}.eclipses.eclipse-${e} -o eclipse-${s}-${e}; done; done
