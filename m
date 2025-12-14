From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] python3Packages.e3-testsuite: move src from missing github release to pypi
Date: Sun, 14 Dec 2025 16:00:55 +0000
Message-ID: <470777.patch.49243a405560@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/49243a40556043000838890bd43c8ba479756b81
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/e3-testsuite/default.nix         | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/e3-testsuite/default.nix b/pkgs/development/python-modules/e3-testsuite/default.nix
index f0a95773a889..2b160c180727 100644
--- a/pkgs/development/python-modules/e3-testsuite/default.nix
+++ b/pkgs/development/python-modules/e3-testsuite/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   e3-core,
-  fetchFromGitHub,
+  fetchPypi,
   pythonOlder,
   setuptools,
 }:
@@ -14,11 +14,10 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.9";
 
-  src = fetchFromGitHub {
-    owner = "AdaCore";
-    repo = "e3-testsuite";
-    tag = "v${version}";
-    hash = "sha256-qG8SHwogBle3demgFJCqcfCh5ktLvOqh2XSwxPCANFk=";
+  src = fetchPypi {
+    inherit version;
+    pname = "e3_testsuite";
+    hash = "sha256-Vu43fIl2ZhmvtwPXPM3GIYojtgwv33zh/3tKNvlUw/Q=";
   };
 
   build-system = [ setuptools ];
@@ -29,7 +28,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Generic testsuite framework in Python";
-    changelog = "https://github.com/AdaCore/e3-testsuite/releases/tag/${src.tag}";
+    changelog = "https://github.com/AdaCore/e3-testsuite/releases/tag/${version}";
     homepage = "https://github.com/AdaCore/e3-testsuite/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ heijligen ];
