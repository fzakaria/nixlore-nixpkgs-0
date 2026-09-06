From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] python3Packages.aioflo: 2021.11.0 -> 2026.09.3
Date: Sun, 06 Sep 2026 01:28:37 +0000
Message-ID: <560380.patch.207d9153b956@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/207d9153b95638a394b049f1943e3dd1cb4d0542
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bachya/aioflo/compare/2021.11.0...2026.09.3

Changelog: https://github.com/bachya/aioflo/releases/tag/2026.09.3
---
 .../python-modules/aioflo/default.nix         | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/aioflo/default.nix b/pkgs/development/python-modules/aioflo/default.nix
index 60332109eaac..22baee38f014 100644
--- a/pkgs/development/python-modules/aioflo/default.nix
+++ b/pkgs/development/python-modules/aioflo/default.nix
@@ -4,7 +4,6 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   poetry-core,
   pytest-aiohttp,
   pytest-asyncio,
@@ -13,25 +12,16 @@
 
 buildPythonPackage rec {
   pname = "aioflo";
-  version = "2021.11.0";
+  version = "2026.09.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "aioflo";
     tag = version;
-    hash = "sha256-7NrOoc1gi8YzZaKvCnHnzAKPlMnMhqxjdyZGN5H/8TQ=";
+    hash = "sha256-VZ0kHqv+SAZ5JfXJRN6kFFYl2V5ahJJCDdf1kdzIj/Q=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Clean-up, https://github.com/bachya/aioflo/pull/65
-      name = "clean-up-build-dependencies.patch";
-      url = "https://github.com/bachya/aioflo/commit/f38d3f6427777ab0eeb56177943679e2570f0634.patch";
-      hash = "sha256-iLgklhEZ61rrdzQoO6rp1HGZcqLsqGNitwIiPNLNHQ4=";
-    })
-  ];
-
   build-system = [ poetry-core ];
 
   dependencies = [ aiohttp ];
@@ -47,11 +37,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aioflo" ];
 
-  disabledTests = [
-    # test is out-dated
-    "test_system_modes"
-  ];
-
   meta = {
     description = "Python library for Flo by Moen Smart Water Detectors";
     homepage = "https://github.com/bachya/aioflo";
