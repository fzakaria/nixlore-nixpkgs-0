From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.translate-toolkit: 3.18.1 -> 3.19.3
Date: Sat, 07 Mar 2026 23:12:10 +0000
Message-ID: <497726.patch.df325c5e2658@nixpkgs.nixlore.dev>
In-Reply-To: <497726@nixpkgs.nixlore.dev>
References: <497726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497726/commits/df325c5e26583e8560aab8e42cecc5d70cb63a5c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/translate/translate/compare/3.18.1...3.19.3

Changelog: https://docs.translatehouse.org/projects/translate-toolkit/en/latest/releases/3.19.3.html
---
 .../translate-toolkit/default.nix             | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
index 031f52ab1385..cfb0f84129e4 100644
--- a/pkgs/development/python-modules/translate-toolkit/default.nix
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -7,10 +7,12 @@
   setuptools-scm,
 
   # dependencies
+  lxml,
   unicode-segmentation-rs,
   urllib3,
+
+  # optional-dependencies
   tomlkit,
-  lxml,
 
   # tests
   aeidon,
@@ -28,25 +30,24 @@
   vobject,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "translate-toolkit";
-  version = "3.18.1";
-
+  version = "3.19.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "translate";
     repo = "translate";
-    tag = version;
-    hash = "sha256-T7Zo2/jx9P+Tz8jwRKRCV1lVv7XIaIoQTIjIVdEj/ZQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-k+gCrY2r1ILeSvjdEHT3wE2LF9Qn76ENe9RRVcaHmq4=";
   };
 
   build-system = [ setuptools-scm ];
 
   dependencies = [
+    lxml
     unicode-segmentation-rs
     urllib3
-    lxml
   ];
 
   optional-dependencies = {
@@ -85,8 +86,8 @@ buildPythonPackage rec {
   meta = {
     description = "Useful localization tools for building localization & translation systems";
     homepage = "https://toolkit.translatehouse.org/";
-    changelog = "https://docs.translatehouse.org/projects/translate-toolkit/en/latest/releases/${src.tag}.html";
+    changelog = "https://docs.translatehouse.org/projects/translate-toolkit/en/latest/releases/${finalAttrs.src.tag}.html";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ erictapen ];
   };
-}
+})
