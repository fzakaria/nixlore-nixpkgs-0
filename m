From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] python3Packages.pendulum: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:09 +0000
Message-ID: <481332.patch.85538dc908c1@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/85538dc908c1bd2a899994a40ce9abe875615842
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pendulum/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index b6472c24528d..2a30200bf269 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -3,8 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  pythonOlder,
   isPyPy,
 
   # build-system
@@ -15,7 +13,6 @@
   iconv,
 
   # dependencies
-  importlib-resources,
   python-dateutil,
   time-machine,
   tzdata,
@@ -58,9 +55,6 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals (!isPyPy) [
     time-machine
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [
-    importlib-resources
   ];
 
   pythonImportsCheck = [ "pendulum" ];
