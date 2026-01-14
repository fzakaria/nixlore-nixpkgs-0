From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] python2Packages.pytest: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:13:06 +0000
Message-ID: <479910.patch.ebbf76a40749@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/ebbf76a40749db3bfe50bd2e96fb15901b178397
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/pytest/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python2-modules/pytest/default.nix b/pkgs/development/python2-modules/pytest/default.nix
index 21a1967e837c..3adb0a7d4aad 100644
--- a/pkgs/development/python2-modules/pytest/default.nix
+++ b/pkgs/development/python2-modules/pytest/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchPypi,
   attrs,
   hypothesis,
@@ -16,7 +15,6 @@
   atomicwrites,
   mock,
   writeText,
-  pathlib2,
   wcwidth,
   packaging,
   isPyPy,
@@ -52,8 +50,7 @@ buildPythonPackage rec {
     wcwidth
     packaging
   ]
-  ++ lib.optionals (!isPy3k) [ funcsigs ]
-  ++ lib.optionals (pythonOlder "3.6") [ pathlib2 ];
+  ++ lib.optionals (!isPy3k) [ funcsigs ];
 
   doCheck = !isPyPy; # https://github.com/pytest-dev/pytest/issues/3460
   checkPhase = ''
