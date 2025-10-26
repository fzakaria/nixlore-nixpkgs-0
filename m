From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] python3Packages.zope-interface: 7.2 -> 8.0.1
Date: Sun, 26 Oct 2025 01:34:17 +0000
Message-ID: <455685.patch.9f174ed4f555@nixpkgs.nixlore.dev>
In-Reply-To: <455685@nixpkgs.nixlore.dev>
References: <455685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455685/commits/9f174ed4f55540198687778f12219c69003d1a52
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.interface/compare/7.2...8.0.1

Changelog: https://github.com/zopefoundation/zope.interface/blob/8.0.1/CHANGES.rst
---
 .../python-modules/zope-interface/default.nix       | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zope-interface/default.nix b/pkgs/development/python-modules/zope-interface/default.nix
index 3c5f5b0c478f..59f156489e38 100644
--- a/pkgs/development/python-modules/zope-interface/default.nix
+++ b/pkgs/development/python-modules/zope-interface/default.nix
@@ -7,21 +7,16 @@
 
 buildPythonPackage rec {
   pname = "zope-interface";
-  version = "7.2";
+  version = "8.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.interface";
     tag = version;
-    hash = "sha256-WrS/YHkEmV1G/Scg0xpyu2uFVWTWnEpajqNDvGioVgc=";
+    hash = "sha256-IYtfd9mJLcwk3FGPWlD5PbrKdIwDQf1Thn6fWFa5Rpo=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools < 74" "setuptools"
-  '';
-
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "zope.interface" ];
@@ -31,8 +26,8 @@ buildPythonPackage rec {
   pythonNamespaces = [ "zope" ];
 
   meta = {
-    changelog = "https://github.com/zopefoundation/zope.interface/blob/${version}/CHANGES.rst";
-    description = "Zope.Interface";
+    changelog = "https://github.com/zopefoundation/zope.interface/blob/${src.tag}/CHANGES.rst";
+    description = "Implementation of object interfaces, a mechanism for labeling objects as conforming to a given API or contract";
     homepage = "https://github.com/zopefoundation/zope.interface";
     license = lib.licenses.zpl21;
     maintainers = [ ];
