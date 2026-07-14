From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.pyicloud: fix build
Date: Tue, 14 Jul 2026 15:39:50 +0000
Message-ID: <541843.patch.a4cb2a936f3b@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/a4cb2a936f3b0d3066fddede59b5e27fe1045bf5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyicloud/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index 6b5464f6ee97..6be7d79f1194 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -15,7 +15,7 @@
   pythonAtLeast,
   requests,
   rich,
-  setuptools,
+  setuptools_80,
   setuptools-scm,
   srp,
   tinyhtml,
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [
-    setuptools
+    setuptools_80
     setuptools-scm
   ];
 
@@ -54,6 +54,8 @@ buildPythonPackage (finalAttrs: {
     tzlocal
   ];
 
+  pythonRelaxDeps = [ "tzlocal" ];
+
   optional-dependencies = {
     cli = [
       rich
