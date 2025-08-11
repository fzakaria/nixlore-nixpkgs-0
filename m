From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cambalache: 0.94.1 -> 0.96.1
Date: Mon, 11 Aug 2025 00:54:16 +0000
Message-ID: <432664.patch.5d92e05969ae@nixpkgs.nixlore.dev>
In-Reply-To: <432664@nixpkgs.nixlore.dev>
References: <432664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432664/commits/5d92e05969ae15944dafc10bb3c0e73223ca3b9a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/jpu/cambalache/-/compare/0.94.1...0.96.1
---
 pkgs/by-name/ca/cambalache/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
index 0e10ba9b654e..032a214b7bf2 100644
--- a/pkgs/by-name/ca/cambalache/package.nix
+++ b/pkgs/by-name/ca/cambalache/package.nix
@@ -19,11 +19,13 @@
   webkitgtk_6_0,
   nix-update-script,
   casilda,
+  libxml2,
+  fetchurl,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cambalache";
-  version = "0.94.1";
+  version = "0.96.1";
   pyproject = false;
 
   # Did not fetch submodule since it is only for tests we don't run.
@@ -32,7 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "jpu";
     repo = "cambalache";
     tag = version;
-    hash = "sha256-dX9YiBCBG/ALWX0W1CjvdUlOCQ6UulnQCiYUscRMKWk=";
+    hash = "sha256-mgXnsE4oUu74nSi5NUuJGLOsSYh8pRnys1fQLJokrbc=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +48,19 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   pythonPath = with python3.pkgs; [
-    pygobject3
+    (pygobject3.overrideAttrs (
+      oldAttr:
+      let
+        version = "3.52.3";
+      in
+      {
+        inherit version;
+        src = fetchurl {
+          url = "mirror://gnome/sources/pygobject/${lib.versions.majorMinor version}/pygobject-${version}.tar.gz";
+          hash = "sha256-AOQn0pHpV0Yqj61lmp+ci+d2/4Kot2vfQC8eruwIbYI=";
+        };
+      }
+    ))
     lxml
   ];
 
@@ -57,6 +71,7 @@ python3.pkgs.buildPythonApplication rec {
     gtksourceview5
     webkitgtk_4_1
     webkitgtk_6_0
+    libxml2
     # For extra widgets support.
     libadwaita
     libhandy
