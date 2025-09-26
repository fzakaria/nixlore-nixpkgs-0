From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.pycaption: 2.2.16 -> 2.2.18
Date: Fri, 26 Sep 2025 09:32:04 +0000
Message-ID: <446288.patch.96e7a4644cdd@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/96e7a4644cddce169bfecfe9a109c499a534ca78
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pbs/pycaption/compare/2.2.16...2.2.18

Changelog: https://github.com/pbs/pycaption/blob/2.2.18/docs/changelog.rst
---
 .../python-modules/pycaption/default.nix         | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
index 438fe2ee5bfc..3252fe500917 100644
--- a/pkgs/development/python-modules/pycaption/default.nix
+++ b/pkgs/development/python-modules/pycaption/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   beautifulsoup4,
@@ -14,17 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pycaption";
-  version = "2.2.16";
-
-  disabled = pythonOlder "3.8";
-
+  version = "2.2.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbs";
     repo = "pycaption";
     tag = version;
-    hash = "sha256-w617mOxvL1alj7jauH4TVsYO0wxMHIFjevdhb4+542s=";
+    hash = "sha256-7XI7vZiFNIvRD1enXC7SffqGIRMX6lPfcioLPJuszEk=";
   };
 
   build-system = [ setuptools ];
@@ -44,11 +40,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  meta = with lib; {
-    changelog = "https://github.com/pbs/pycaption/blob/${version}/docs/changelog.rst";
+  meta = {
+    changelog = "https://github.com/pbs/pycaption/blob/${src.tag}/docs/changelog.rst";
     description = "Closed caption converter";
     homepage = "https://github.com/pbs/pycaption";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
