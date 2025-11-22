From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.timezonefinder: cleanup
Date: Sat, 22 Nov 2025 22:49:07 +0000
Message-ID: <464127.patch.ef50d867531e@nixpkgs.nixlore.dev>
In-Reply-To: <464127@nixpkgs.nixlore.dev>
References: <464127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464127/commits/ef50d867531e42a1e19e534b016b061f8958d0a8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timezonefinder/default.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/timezonefinder/default.nix b/pkgs/development/python-modules/timezonefinder/default.nix
index 028bd2152255..a763b0b13fae 100644
--- a/pkgs/development/python-modules/timezonefinder/default.nix
+++ b/pkgs/development/python-modules/timezonefinder/default.nix
@@ -2,15 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  poetry-core,
+  setuptools,
   cffi,
   flatbuffers,
   h3,
-  numba,
   numpy,
-  poetry-core,
-  pytestCheckHook,
-  setuptools,
+  numba,
   pydantic,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -62,12 +62,12 @@ buildPythonPackage rec {
     "tests/utils_test.py"
   ];
 
-  meta = with lib; {
-    description = "Module for finding the timezone of any point on earth (coordinates) offline";
+  meta = {
+    description = "Find the timezone of any point on earth (coordinates) offline";
     homepage = "https://github.com/MrMinimal64/timezonefinder";
     changelog = "https://github.com/jannikmi/timezonefinder/blob/${src.tag}/CHANGELOG.rst";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "timezonefinder";
   };
 }
