From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pathlib2: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 01:47:00 +0000
Message-ID: <479906.patch.d225e8652276@nixpkgs.nixlore.dev>
In-Reply-To: <479906@nixpkgs.nixlore.dev>
References: <479906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479906/commits/d225e8652276ad283359deba3eee70149a41d420
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pathlib2/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
index afb3a3af3a58..f922218f9142 100644
--- a/pkgs/development/python-modules/pathlib2/default.nix
+++ b/pkgs/development/python-modules/pathlib2/default.nix
@@ -3,9 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   six,
-  pythonOlder,
-  scandir ? null,
-  typing,
 }:
 
 buildPythonPackage rec {
@@ -20,10 +17,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     six
-  ]
-  ++ lib.optionals (pythonOlder "3.5") [
-    scandir
-    typing
   ];
 
   meta = {
