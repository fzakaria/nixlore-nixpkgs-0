From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/75] python3Packages.idasen-ha: fix bleak-1.0.0 compat
Date: Wed, 06 Aug 2025 20:30:27 +0000
Message-ID: <431577.patch.84d246788da1@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/84d246788da14ba23a0ba8ce6ec6cf6b48a22934
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idasen-ha/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/idasen-ha/default.nix b/pkgs/development/python-modules/idasen-ha/default.nix
index 1475d6a85e36..93039a88e879 100644
--- a/pkgs/development/python-modules/idasen-ha/default.nix
+++ b/pkgs/development/python-modules/idasen-ha/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   idasen,
   lib,
   pytest-asyncio,
@@ -20,6 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-Z4MfJGL2uDqY1ddoV2fB+Ty/dKFhCUY8qBfP/i/naJs=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "bleak-1.0.0-compat.patch";
+      url = "https://github.com/abmantis/idasen-ha/commit/57e5ba4affb99b17ffc95a33a0aec60c7518be2b.patch";
+      hash = "sha256-Jc6e9uYrifXZ91aNhoxqyquq1WMzHWrVKPBXYhosbRM=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ idasen ];
