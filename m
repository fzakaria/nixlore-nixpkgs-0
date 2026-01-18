From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/43] python3Packages.ignite: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:00 +0000
Message-ID: <481332.patch.cab474c1fb88@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/cab474c1fb88dc84a9e1fcc297a8d4b06b558863
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ignite/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
index 017f94b1a01a..0f498a60ef9f 100644
--- a/pkgs/development/python-modules/ignite/default.nix
+++ b/pkgs/development/python-modules/ignite/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   pytestCheckHook,
   pytest-xdist,
@@ -41,8 +39,8 @@ buildPythonPackage rec {
     torchvision
   ];
 
-  # runs successfully in 3.9, however, async isn't correctly closed so it will fail after test suite.
-  doCheck = pythonOlder "3.9";
+  # async isn't correctly closed so it will fail after test suite.
+  doCheck = false;
 
   enabledTestPaths = [
     "tests/"
