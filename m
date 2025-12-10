From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blinkpy: 0.24.1 -> 0.25.1
Date: Wed, 10 Dec 2025 01:43:59 +0000
Message-ID: <469462.patch.bb306376d845@nixpkgs.nixlore.dev>
In-Reply-To: <469462@nixpkgs.nixlore.dev>
References: <469462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469462/commits/bb306376d8453c424cbfd5271f445c1e4b192e4c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fronzbot/blinkpy/compare/v0.24.1...v0.25.1

Changelog: https://github.com/fronzbot/blinkpy/releases/tag/v0.25.1
---
 pkgs/development/python-modules/blinkpy/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/blinkpy/default.nix b/pkgs/development/python-modules/blinkpy/default.nix
index f45638c7492f..c54315f5fea3 100644
--- a/pkgs/development/python-modules/blinkpy/default.nix
+++ b/pkgs/development/python-modules/blinkpy/default.nix
@@ -8,7 +8,6 @@
   pytestCheckHook,
   python-dateutil,
   python-slugify,
-  pythonOlder,
   requests,
   setuptools,
   sortedcontainers,
@@ -16,16 +15,14 @@
 
 buildPythonPackage rec {
   pname = "blinkpy";
-  version = "0.24.1";
+  version = "0.25.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "fronzbot";
     repo = "blinkpy";
     tag = "v${version}";
-    hash = "sha256-UjkVpXqGOOwtpBslQB61osaQvkuvD4A+xeUrMpyWetg=";
+    hash = "sha256-K8VnpoKFE2O4FuLliV2CrMQwFkCHbBmu2bFut6Ncmqw=";
   };
 
   postPatch = ''
@@ -34,9 +31,9 @@ buildPythonPackage rec {
       --replace-fail "setuptools>=68,<81" setuptools
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiofiles
     aiohttp
     python-dateutil
