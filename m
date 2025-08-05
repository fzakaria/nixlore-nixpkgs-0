From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.ufo2ft: 3.5.1 -> 3.6.0
Date: Tue, 05 Aug 2025 02:51:49 +0000
Message-ID: <431074.patch.fd87e2d11545@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/fd87e2d1154525d3befe7ffe4a712b64e7732c49
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/googlefonts/ufo2ft/releases/tag/v3.6.0

This commit was automatically generated using update-python-libraries.
---
 .../development/python-modules/ufo2ft/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index c3a9401600a1..871fb640c09f 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -15,31 +15,20 @@
   skia-pathops,
   syrupy,
   ufolib2,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
   pname = "ufo2ft";
-  version = "3.5.1";
+  version = "3.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-FUITbL+FnscmZjZMlgh/dX4+tJR6MD0LoH5jDNisQkI=";
+    hash = "sha256-hKqTjD8cTgyxHZnaojPAT5JY11okvLiNOnemoULnpmw=";
   };
 
-  patches = [
-    # Unreleased patch for fonttools >= 4.58.5
-    # https://github.com/googlefonts/ufo2ft/issues/920
-    (fetchpatch {
-      name = "ufo2ft-fonttools-4.58.5.patch";
-      url = "https://github.com/googlefonts/ufo2ft/commit/5ca4800ef39167c377fc669b41e146520cfa641b.patch";
-      hash = "sha256-7hEO6D7LK+LxTK1jcaC8kLw/9ZOOpr41qFysLrZBZ4M=";
-    })
-  ];
-
   build-system = [
     setuptools-scm
   ];
