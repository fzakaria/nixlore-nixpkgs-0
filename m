From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.maestral, maestral-qt: set updateScript
Date: Fri, 24 Oct 2025 07:22:27 +0000
Message-ID: <455148.patch.764dfbc538ee@nixpkgs.nixlore.dev>
In-Reply-To: <455148@nixpkgs.nixlore.dev>
References: <455148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455148/commits/764dfbc538ee2d1723e4f7c4cfbf041fe33fa2db
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid automatic updates to development tags.
---
 pkgs/by-name/ma/maestral-gui/package.nix             | 9 ++++++++-
 pkgs/development/python-modules/maestral/default.nix | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestral-gui/package.nix b/pkgs/by-name/ma/maestral-gui/package.nix
index 0d2ecbeee604..2fbe16bae18a 100644
--- a/pkgs/by-name/ma/maestral-gui/package.nix
+++ b/pkgs/by-name/ma/maestral-gui/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3,
   qt6,
+  gitUpdater,
   nixosTests,
 }:
 
@@ -64,7 +65,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "maestral_qt" ];
 
-  passthru.tests.maestral = nixosTests.maestral;
+  passthru = {
+    updateScript = gitUpdater {
+      ignoredVersions = "dev";
+      rev-prefix = "v";
+    };
+    tests.maestral = nixosTests.maestral;
+  };
 
   __structuredAttrs = true;
 
diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index bb7e36e65961..027768672711 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -25,6 +25,7 @@
   watchdog,
   xattr,
   pytestCheckHook,
+  gitUpdater,
   nixosTests,
 }:
 
@@ -117,7 +118,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "maestral" ];
 
-  passthru.tests.maestral = nixosTests.maestral;
+  passthru = {
+    updateScript = gitUpdater {
+      ignoredVersions = "dev";
+      rev-prefix = "v";
+    };
+    tests.maestral = nixosTests.maestral;
+  };
 
   meta = {
     description = "Open-source Dropbox client for macOS and Linux";
