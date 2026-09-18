From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] treewide: disable python bulk updater for monorepo MatthiasValvekens/pyHanko
Date: Fri, 18 Sep 2026 19:12:12 +0000
Message-ID: <564691.patch.33dbeab8b560@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/33dbeab8b560e923560242ad7254df5272e72cf4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhanko-certvalidator/default.nix | 12 ++++++++----
 pkgs/development/python-modules/pyhanko/default.nix  |  2 ++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
index bae9d70e3695..cbf2b8401e2b 100644
--- a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
+++ b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
@@ -57,10 +57,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyhanko_certvalidator" ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex=pyhanko-certvalidator/v(.*)"
-    ];
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=pyhanko-certvalidator/v(.*)"
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 1f579bda97ff..3d8870bacda4 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -138,6 +138,8 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "pyhanko" ];
 
   passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
     testData = buildPythonPackage {
       pname = "common-test-utils";
       inherit (finalAttrs) version src;
