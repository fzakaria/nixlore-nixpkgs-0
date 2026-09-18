From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] treewide: disable python bulk updater for monorepo syrupy-project/syrupy
Date: Fri, 18 Sep 2026 19:12:17 +0000
Message-ID: <564691.patch.4cb976ffcf61@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/4cb976ffcf6163ac86d1d6dffc0d651700e1648d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syrupy/6.nix       | 5 +++++
 pkgs/development/python-modules/syrupy/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/syrupy/6.nix b/pkgs/development/python-modules/syrupy/6.nix
index 90366db56a9c..d9ff97878d31 100644
--- a/pkgs/development/python-modules/syrupy/6.nix
+++ b/pkgs/development/python-modules/syrupy/6.nix
@@ -43,6 +43,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "syrupy" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     changelog = "https://github.com/syrupy-project/syrupy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Pytest Snapshot Test Utility";
diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 08a2e69b4708..2973cfc3e9aa 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -43,6 +43,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "syrupy" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     changelog = "https://github.com/syrupy-project/syrupy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Pytest Snapshot Test Utility";
