From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gftools: updateScript ignore wrong version
Date: Tue, 08 Sep 2026 08:57:51 +0000
Message-ID: <561206.patch.c63b802c988f@nixpkgs.nixlore.dev>
In-Reply-To: <561206@nixpkgs.nixlore.dev>
References: <561206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561206/commits/c63b802c988f77ca9cf6cdc50fef0c4adebb787d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index 97b29cc21b3a..d37f9f3ed38c 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -50,6 +50,7 @@
   vharfbuzz,
   vttlib,
   python,
+  gitUpdater,
 }:
 
 let
@@ -193,6 +194,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "gftools" ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    # Miss Released version
+    ignoredVersions = "0.9991";
+  };
+
   meta = {
     description = "Misc tools for working with the Google Fonts library";
     homepage = "https://github.com/googlefonts/gftools";
