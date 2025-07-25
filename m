From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-spice: format
Date: Fri, 25 Jul 2025 14:12:02 +0000
Message-ID: <428350.patch.6eed7fbac832@nixpkgs.nixlore.dev>
In-Reply-To: <428350@nixpkgs.nixlore.dev>
References: <428350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428350/commits/6eed7fbac832c0a11deba0669596dd955364f8d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-spice/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
index cc1045a7665a..26d043123887 100644
--- a/pkgs/by-name/gi/git-spice/package.nix
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -37,21 +37,20 @@ buildGo124Module rec {
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck =
-    ''
-      # timeout on both aarch64-darwin and x86_64-linux
-      rm testdata/script/issue725_pre_push_hook_worktree.txt
+  preCheck = ''
+    # timeout on both aarch64-darwin and x86_64-linux
+    rm testdata/script/issue725_pre_push_hook_worktree.txt
 
-      # failing on both aarch64-darwin and x86_64-linux
-      # TODO: check if this still fails after next release
-      rm testdata/script/branch_restack_conflict_no_edit.txt
-    ''
+    # failing on both aarch64-darwin and x86_64-linux
+    # TODO: check if this still fails after next release
+    rm testdata/script/branch_restack_conflict_no_edit.txt
+  ''
 
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      # timeout
-      rm testdata/script/branch_submit_remote_prompt.txt
-      rm testdata/script/branch_submit_multiple_pr_templates.txt
-    '';
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+    # timeout
+    rm testdata/script/branch_submit_remote_prompt.txt
+    rm testdata/script/branch_submit_multiple_pr_templates.txt
+  '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd gs \
