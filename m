From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ct3: rename from cheetah3
Date: Fri, 24 Jul 2026 19:00:53 +0000
Message-ID: <545346.patch.e0c8b3d1f3de@nixpkgs.nixlore.dev>
In-Reply-To: <545346@nixpkgs.nixlore.dev>
References: <545346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545346/commits/e0c8b3d1f3de6b378679fd0915a6dc9f22aa02bd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix           |  2 +-
 pkgs/by-name/si/sickgear/package.nix          |  2 +-
 .../python-modules/cheetah3/default.nix       | 33 -------------------
 .../python-modules/ct3/default.nix            | 33 +++++++++++++++++++
 pkgs/servers/nosql/mongodb/mongodb.nix        |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +--
 7 files changed, 39 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cheetah3/default.nix
 create mode 100644 pkgs/development/python-modules/ct3/default.nix

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 0ffa4d855104..2d5cc67fdfca 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -24,11 +24,11 @@ let
       babelfish
       cffi
       chardet
-      cheetah3
       cheroot
       cherrypy
       configobj
       cryptography
+      ct3
       feedparser
       guessit
       jaraco-classes
diff --git a/pkgs/by-name/si/sickgear/package.nix b/pkgs/by-name/si/sickgear/package.nix
index 267dd09a3982..cf24f24b0d3b 100644
--- a/pkgs/by-name/si/sickgear/package.nix
+++ b/pkgs/by-name/si/sickgear/package.nix
@@ -10,7 +10,7 @@
 let
   pythonEnv = python3.withPackages (
     ps: with ps; [
-      cheetah3
+      ct3
       lxml
     ]
   );
diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
deleted file mode 100644
index 2b7f46b2e646..000000000000
--- a/pkgs/development/python-modules/cheetah3/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "cheetah3";
-  version = "3.4.0.post5";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "CheetahTemplate3";
-    repo = "cheetah3";
-    tag = finalAttrs.version;
-    hash = "sha256-qWV6ncSe4JbGZD7sLc/kEXY1pUM1II24UgsS/zX872Y=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "Cheetah" ];
-
-  meta = {
-    description = "Template engine and code generation tool";
-    homepage = "https://www.cheetahtemplate.org/";
-    changelog = "https://github.com/CheetahTemplate3/cheetah3/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pjjw ];
-  };
-})
diff --git a/pkgs/development/python-modules/ct3/default.nix b/pkgs/development/python-modules/ct3/default.nix
new file mode 100644
index 000000000000..74c48f1e5c85
--- /dev/null
+++ b/pkgs/development/python-modules/ct3/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ct3";
+  version = "3.4.0.post5";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "CheetahTemplate3";
+    repo = "cheetah3";
+    tag = finalAttrs.version;
+    hash = "sha256-qWV6ncSe4JbGZD7sLc/kEXY1pUM1II24UgsS/zX872Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "Cheetah" ];
+
+  meta = {
+    description = "Template engine and code generation tool";
+    homepage = "https://www.cheetahtemplate.org/";
+    changelog = "https://github.com/CheetahTemplate3/cheetah3/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pjjw ];
+  };
+})
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 81ff4297f58c..833bb100dcec 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -37,7 +37,7 @@ let
   python = scons.python.withPackages (
     ps: with ps; [
       pyyaml
-      cheetah3
+      ct3
       psutil
       setuptools_80
       distutils
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ac7b229aa309..07761f2326f4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -152,6 +152,7 @@ mapAliases {
   chai = throw "'chai' has been removed as it is no longer maintained upstream and the repository was archived"; # Added 2026-06-08
   characteristic = throw "'characteristic' has been removed because it is no longer maintained upstream"; # Added 2026-01-14
   chart-studio = throw "'chart-studio' has been removed as it is no longer maintained upstream"; # Added 2026-03-12
+  cheetah3 = ct3; # added 2026-07-24
   chromeprint = throw "'chromaprint' was removed as it depended on m2r which was removed."; # Added 2026-05-27
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e71c89c0aef8..e77a95b69a27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3058,8 +3058,6 @@ self: super: with self; {
 
   checksumdir = callPackage ../development/python-modules/checksumdir { };
 
-  cheetah3 = callPackage ../development/python-modules/cheetah3 { };
-
   chefiq-ble = callPackage ../development/python-modules/chefiq-ble { };
 
   cheroot = callPackage ../development/python-modules/cheroot { };
@@ -3767,6 +3765,8 @@ self: super: with self; {
 
   csvw = callPackage ../development/python-modules/csvw { };
 
+  ct3 = callPackage ../development/python-modules/ct3 { };
+
   ctap-keyring-device = callPackage ../development/python-modules/ctap-keyring-device { };
 
   ctranslate2 = callPackage ../development/python-modules/ctranslate2 {
