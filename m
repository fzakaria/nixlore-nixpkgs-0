From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.pytomlpp: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:13:01 +0000
Message-ID: <479910.patch.e8af6bcadbbf@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/e8af6bcadbbfcbc93e20dcb563de223b0eac3940
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytomlpp/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytomlpp/default.nix b/pkgs/development/python-modules/pytomlpp/default.nix
index 02cd9bc95a61..4866d8469ee5 100644
--- a/pkgs/development/python-modules/pytomlpp/default.nix
+++ b/pkgs/development/python-modules/pytomlpp/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   pybind11,
   pytestCheckHook,
   python-dateutil,
@@ -40,8 +39,7 @@ buildPythonPackage rec {
     matplotlib
   ];
 
-  # pelican requires > 2.7
-  doCheck = !pythonOlder "3.6";
+  doCheck = true;
 
   disabledTests = [
     # incompatible with pytest7
