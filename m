From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepdiff: 8.5.0 -> 8.6.1
Date: Thu, 04 Sep 2025 10:56:55 +0000
Message-ID: <440116.patch.5a193723a41c@nixpkgs.nixlore.dev>
In-Reply-To: <440116@nixpkgs.nixlore.dev>
References: <440116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440116/commits/5a193723a41caf2b1c156b1906a18621f361f46e
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepdiff/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index 7a38d9f02ce0..94428d5daa3b 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -20,21 +20,23 @@
   numpy,
   pytestCheckHook,
   python-dateutil,
+  pydantic,
   tomli-w,
   polars,
   pandas,
+  uuid6,
 }:
 
 buildPythonPackage rec {
   pname = "deepdiff";
-  version = "8.5.0";
+  version = "8.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "seperman";
     repo = "deepdiff";
     tag = version;
-    hash = "sha256-JIxlWy2uVpI98BmpH2+EyOxfYBoO2G2S0D9krduVo08=";
+    hash = "sha256-1DB1OgIS/TSMd+Pqd2vvW+qwM/b5+Dy3qStlg+asidE=";
   };
 
   build-system = [
@@ -60,16 +62,15 @@ buildPythonPackage rec {
     numpy
     pytestCheckHook
     python-dateutil
+    pydantic
     tomli-w
     polars
     pandas
+    uuid6
   ]
   ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTests = [
-    # not compatible with pydantic 2.x
-    "test_pydantic1"
-    "test_pydantic2"
     # Require pytest-benchmark
     "test_cache_deeply_nested_a1"
     "test_lfu"
