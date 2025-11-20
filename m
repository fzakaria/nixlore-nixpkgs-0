From: "MOIS3Y" <stepan@zhukovsky.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail: fix missing static files
Date: Thu, 20 Nov 2025 13:45:27 +0000
Message-ID: <463483.patch.e53e1011ef0d@nixpkgs.nixlore.dev>
In-Reply-To: <463483@nixpkgs.nixlore.dev>
References: <463483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463483/commits/e53e1011ef0d2670a51608944abb3ac3bbbe7fcf
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to PyPI source to fix missing admin CSS/JS.
GitHub source requires uncompiled static assets.

Fixes: #463463
---
 pkgs/development/python-modules/wagtail/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index e7fba326c845..5f569085bdc6 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
 
   # build-system
   setuptools,
@@ -35,11 +35,12 @@ buildPythonPackage rec {
   version = "7.2";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "wagtail";
-    repo = "wagtail";
-    tag = "v${version}";
-    hash = "sha256-o/4jn32ffR3BPVNwtFKJ6PowXYi7SpjBqghdeZIl5tM=";
+  # The GitHub source requires some assets to be compiled, which in turn
+  # requires fixing the upstream package lock. We need to use the PyPI release
+  # until https://github.com/wagtail/wagtail/pull/13136 gets merged.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ijnfkIvWSrAp4IvxkfR19UzJFPhKpB6a55tBv0HVXsM=";
   };
 
   build-system = [
