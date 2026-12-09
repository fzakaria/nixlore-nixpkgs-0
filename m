From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk-pyocd: 0.3.10 -> 0.3.12
Date: Wed, 09 Dec 2026 17:31:10 +0000
Message-ID: <599939.patch.518e997d66d1@nixpkgs.nixlore.dev>
In-Reply-To: <599939@nixpkgs.nixlore.dev>
References: <599939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599939/commits/518e997d66d1411ae5601959b34ad84581b70f96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spsdk-pyocd/default.nix     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
index be25a3c09202..9c6395d43fbe 100644
--- a/pkgs/development/python-modules/spsdk-pyocd/default.nix
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -19,16 +19,16 @@
   spsdk-pyocd,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "spsdk-pyocd";
-  version = "0.3.10";
+  version = "0.3.12";
   pyproject = true;
 
   # Latest tag missing on GitHub
   src = fetchPypi {
     pname = "spsdk_pyocd";
-    inherit version;
-    hash = "sha256-JKXrhhTyLFMNs4zZDC3Ke4xWvx33fAMsWNSrfaY5CW8=";
+    inherit (finalAttrs) version;
+    hash = "sha256-EKzfy2CA90jNm15NABf1wiL0pAS+xOmtl3kCYXg9tRM=";
   };
 
   build-system = [
@@ -38,10 +38,10 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "pyocd"
   ];
-
-  # Prevent circular dependency: spsdk depends on spsdk-pyocd
-  pythonRemoveDeps = [ "spsdk" ];
-
+  pythonRemoveDeps = [
+    # Prevent circular dependency: spsdk depends on spsdk-pyocd
+    "spsdk"
+  ];
   dependencies = [
     pyocd
   ];
@@ -75,4 +75,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
