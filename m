From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.unearth: 0.18.3 -> 0.19.0
Date: Tue, 08 Dec 2026 18:30:56 +0000
Message-ID: <599524.patch.0154014a9fa5@nixpkgs.nixlore.dev>
In-Reply-To: <599524@nixpkgs.nixlore.dev>
References: <599524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599524/commits/0154014a9fa5de83819bd0b41d5248a1ff3b22f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frostming/unearth/compare/0.18.3...0.19.0

Changelog: https://github.com/frostming/unearth/releases/tag/0.19.0
---
 .../python-modules/unearth/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
index 4236e7359b9a..0123d95e7381 100644
--- a/pkgs/development/python-modules/unearth/default.nix
+++ b/pkgs/development/python-modules/unearth/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   packaging,
   pdm-backend,
-  httpx,
+  httpx2,
   flask,
   pytest-httpserver,
   pytest-mock,
@@ -15,19 +15,21 @@
 
 buildPythonPackage rec {
   pname = "unearth";
-  version = "0.18.3";
+  version = "0.19.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FAZ88RQckG94fW2dBwy8/dRD/RBYrsqmUM6VGaoQ29w=";
+  src = fetchFromGitHub {
+    owner = "frostming";
+    repo = "unearth";
+    tag = version;
+    hash = "sha256-tbHtYM67LcDkk693e14ylPU2Zj+BR8bYtmKDCGHpkCE=";
   };
 
   build-system = [ pdm-backend ];
 
   dependencies = [
     packaging
-    httpx
+    httpx2
   ];
 
   __darwinAllowLocalNetworking = true;
