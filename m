From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.datalad: disable additional slow tests
Date: Mon, 02 Nov 2026 23:57:09 +0000
Message-ID: <582474.patch.93e379bdf33d@nixpkgs.nixlore.dev>
In-Reply-To: <582474@nixpkgs.nixlore.dev>
References: <582474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582474/commits/93e379bdf33d85da1ba67a403afa8f33cc85ea4b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index f604b9e40c4d..c283eca5d5bf 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -151,12 +151,16 @@ buildPythonPackage (finalAttrs: {
     # Times out
     "test_rerun_unrelated_nonrun_left_run_right"
 
-    # Top five slowest (2/3 of total runtime)
+    # Top eight slowest (majority of total runtime)
     "test_files_split"
     "test_gitannex_local"
     "test_save_hierarchy"
     "test_recurse_existing"
     "test_source_candidate_subdataset"
+    "test_get_subdatasets"
+    "test_gitrepo_save_all"
+    "test_ria_postclonecfg"
+
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # pbcopy not found
