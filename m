From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] treewide: disable python bulk updater for monorepo python-cmd2/cmd2
Date: Fri, 18 Sep 2026 19:11:53 +0000
Message-ID: <564691.patch.2cd943946591@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/2cd943946591868c0c3b332aaa40867687935a9c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmd2/default.nix   | 5 +++++
 pkgs/development/python-modules/cmd2_4/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 61013b2e698b..ce4191887497 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -49,6 +49,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "cmd2" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Enhancements for standard library's cmd module";
     homepage = "https://github.com/python-cmd2/cmd2";
diff --git a/pkgs/development/python-modules/cmd2_4/default.nix b/pkgs/development/python-modules/cmd2_4/default.nix
index 51bb8b9ba3f8..c9db6f49a1eb 100644
--- a/pkgs/development/python-modules/cmd2_4/default.nix
+++ b/pkgs/development/python-modules/cmd2_4/default.nix
@@ -59,6 +59,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "cmd2" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Enhancements for standard library's cmd module";
     homepage = "https://github.com/python-cmd2/cmd2";
