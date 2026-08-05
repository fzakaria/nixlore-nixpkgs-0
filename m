From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.cliff: 4.13.2 -> 4.15.0
Date: Wed, 05 Aug 2026 13:26:22 +0000
Message-ID: <549532.patch.e111f8885b70@nixpkgs.nixlore.dev>
In-Reply-To: <549532@nixpkgs.nixlore.dev>
References: <549532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549532/commits/e111f8885b705b81e9f8d8efb8b48678c31273d3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/cliff/compare/4.13.2...4.15.0
---
 pkgs/development/python-modules/cliff/default.nix | 13 ++-----------
 pkgs/development/python-modules/cliff/tests.nix   |  2 --
 2 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 1058424f75c9..94ae6a736f9c 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   fetchPypi,
   autopage,
   cmd2,
@@ -16,22 +15,14 @@
 
 buildPythonPackage rec {
   pname = "cliff";
-  version = "4.13.2";
+  version = "4.15.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6Um1hbm2RUnehziM79Seh91jCVziufO5j5Ej182Uvho=";
+    hash = "sha256-7KaZ9rOQx1Xm7RgWp2zfwav19e99HO4Z84M2Z6Oh/jk=";
   };
 
-  patches = [
-    # Fix compatibility with Python 3.14.3
-    (fetchpatch {
-      url = "https://github.com/openstack/cliff/commit/391261c849c994ca2d3f42926497e633047ed8c7.patch";
-      hash = "sha256-jcjZKJlcJ8C4VKJejb/bjJ6Li4JjeC2xWK/nFWzIL2c=";
-    })
-  ];
-
   build-system = [
     openstackdocstheme
     pbr
diff --git a/pkgs/development/python-modules/cliff/tests.nix b/pkgs/development/python-modules/cliff/tests.nix
index bcf0950dad1d..965f3ccea4db 100644
--- a/pkgs/development/python-modules/cliff/tests.nix
+++ b/pkgs/development/python-modules/cliff/tests.nix
@@ -3,7 +3,6 @@
   cliff,
   sphinx,
   stestr,
-  testscenarios,
 }:
 
 buildPythonPackage {
@@ -24,7 +23,6 @@ buildPythonPackage {
     cliff
     sphinx
     stestr
-    testscenarios
   ];
 
   checkPhase = ''
