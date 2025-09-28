From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] wip
Date: Sun, 28 Sep 2025 16:08:07 +0000
Message-ID: <446934.patch.0d4a4254e891@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/0d4a4254e891538fe63a55267c9b218cba1eb61c
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ponytail/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
index 77613b3900e8..c728fe5c6fde 100644
--- a/pkgs/development/python-modules/ponytail/default.nix
+++ b/pkgs/development/python-modules/ponytail/default.nix
@@ -3,13 +3,16 @@
   buildPythonPackage,
   python,
   fetchPypi,
-  setuptools,
+  meson,
+  ninja,
+  fetchFromGitLab,
+  pkg-config,
 }:
 
 buildPythonPackage rec {
   pname = "ponytail";
   version = "0.0.12-dev";
-  pyproject = true;
+  format = "other";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -20,7 +23,9 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
+    meson
+    ninja
+    pkg-config
   ];
 
   propagatedBuildInputs = [
