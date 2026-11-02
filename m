From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.datalad-next: fails to build; mark as broken
Date: Mon, 02 Nov 2026 23:57:10 +0000
Message-ID: <582474.patch.d62a64063034@nixpkgs.nixlore.dev>
In-Reply-To: <582474@nixpkgs.nixlore.dev>
References: <582474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582474/commits/d62a64063034ba9136aadfe23ebbe8ca22b154be
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-next/default.nix | 3 +++
 pkgs/development/python-modules/datalad/default.nix      | 3 +--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index 8a063e55244a..77c983207519 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -124,5 +124,8 @@ buildPythonPackage {
     homepage = "https://github.com/datalad/datalad-next";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gador ];
+    # fails with 'flaky' not found in `markers` configuration option
+    # while applying internal patches
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index c283eca5d5bf..16bb04294aae 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -151,7 +151,7 @@ buildPythonPackage (finalAttrs: {
     # Times out
     "test_rerun_unrelated_nonrun_left_run_right"
 
-    # Top eight slowest (majority of total runtime)
+    # Top eight slowest in descending order
     "test_files_split"
     "test_gitannex_local"
     "test_save_hierarchy"
@@ -160,7 +160,6 @@ buildPythonPackage (finalAttrs: {
     "test_get_subdatasets"
     "test_gitrepo_save_all"
     "test_ria_postclonecfg"
-
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # pbcopy not found
