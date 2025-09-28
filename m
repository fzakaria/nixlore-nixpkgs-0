From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] didnt make it better
Date: Sun, 28 Sep 2025 16:08:11 +0000
Message-ID: <446934.patch.ca95dc040cfc@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/ca95dc040cfc0ee041bb9af76926e641f51757bf
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ponytail/default.nix       | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
index 1c239dd21235..3b7cd172abb4 100644
--- a/pkgs/development/python-modules/ponytail/default.nix
+++ b/pkgs/development/python-modules/ponytail/default.nix
@@ -8,6 +8,12 @@
   fetchFromGitLab,
   pkg-config,
   setuptools,
+  dbus,
+  at-spi2-core,
+  gtk3,
+  pygobject3,
+  pyatspi,
+  pycairo,
 }:
 
 buildPythonPackage rec {
@@ -15,6 +21,11 @@ buildPythonPackage rec {
   version = "0.0.12-dev";
   pyproject = true;
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "ofourdan";
@@ -29,6 +40,13 @@ buildPythonPackage rec {
 [project]
 name = "ponytail"
 version = "0.0.12-dev"
+dependencies = [
+]
+
+[build-system]
+requires = ["setuptools>=42", "wheel"]
+build-backend = "setuptools.build_meta"
+
     ' >> pyproject.toml
     cat pyproject.toml
   '';
@@ -39,7 +57,16 @@ version = "0.0.12-dev"
     setuptools
   ];
 
+  nativeBuildInputs = [
+    dbus
+  ];
+
   propagatedBuildInputs = [
+    at-spi2-core
+    gtk3
+    pygobject3
+    pyatspi
+    pycairo
   ];
 
   meta = with lib; {
