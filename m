From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wagtail: 7.2.2 -> 7.3
Date: Tue, 17 Feb 2026 03:41:40 +0000
Message-ID: <491263.patch.fdc57b03c3ae@nixpkgs.nixlore.dev>
In-Reply-To: <491263@nixpkgs.nixlore.dev>
References: <491263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491263/commits/fdc57b03c3ae8ce8d586b1f786315ac4b5d6cd2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wagtail/wagtail/blob/v7.3/CHANGELOG.txt
---
 .../python-modules/wagtail/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 9093204a71f3..5293da6e53be 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -30,24 +30,27 @@
   callPackage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wagtail";
-  version = "7.2.2";
+  version = "7.3";
   pyproject = true;
 
   # The GitHub source requires some assets to be compiled, which in turn
   # requires fixing the upstream package lock. We need to use the PyPI release
   # until https://github.com/wagtail/wagtail/pull/13136 gets merged.
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-v2rao6zZDZ7nc0dW3XAxsJAe7bgKSqTlGIqx5IHOML4=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-gcNEllKxc0H8eU1lvdIIrp4V8hdD6KbKa8LOLntzEs4=";
   };
 
   build-system = [
     setuptools
   ];
 
-  pythonRelaxDeps = [ "django-tasks" ];
+  pythonRelaxDeps = [
+    "django-tasks"
+    "modelsearch"
+  ];
 
   dependencies = [
     anyascii
@@ -83,8 +86,8 @@ buildPythonPackage rec {
     description = "Django content management system focused on flexibility and user experience";
     mainProgram = "wagtail";
     homepage = "https://github.com/wagtail/wagtail";
-    changelog = "https://github.com/wagtail/wagtail/blob/v${version}/CHANGELOG.txt";
+    changelog = "https://github.com/wagtail/wagtail/blob/v${finalAttrs.version}/CHANGELOG.txt";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ sephi ];
   };
-}
+})
