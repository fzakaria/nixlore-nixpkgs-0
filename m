From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mocket: 3.14.4 -> 3.15.1
Date: Tue, 08 Dec 2026 00:47:38 +0000
Message-ID: <599037.patch.e4f48dca9d04@nixpkgs.nixlore.dev>
In-Reply-To: <599037@nixpkgs.nixlore.dev>
References: <599037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599037/commits/e4f48dca9d04c885f0fa81fa40e7961e5bf657a1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mindflayer/python-mocket/compare/3.14.4...3.15.1

Changelog: https://github.com/mindflayer/python-mocket/releases/tag/3.15.1
---
 pkgs/development/python-modules/mocket/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index f95762e7cf8d..debff4a33f8c 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   stdenv,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   hatchling,
@@ -37,12 +37,14 @@
 
 buildPythonPackage rec {
   pname = "mocket";
-  version = "3.14.4";
+  version = "3.15.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-lfEO2gUKkVDNiX4Tz8C2kIXEVdIUmMvdefh2+lHPmtA=";
+  src = fetchFromGitHub {
+    owner = "mindflayer";
+    repo = "python-mocket";
+    tag = version;
+    hash = "sha256-gMvBOQEVCgDdxH4lMpofklBCfQJz6UqHev72olbNoKg=";
   };
 
   build-system = [ hatchling ];
