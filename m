From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.remctl: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 01:47:01 +0000
Message-ID: <479906.patch.9b319988ce10@nixpkgs.nixlore.dev>
In-Reply-To: <479906@nixpkgs.nixlore.dev>
References: <479906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479906/commits/9b319988ce105b17690b75a91e46e2b491a55683
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/remctl/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
index 3475943d4269..908334b1cfe1 100644
--- a/pkgs/development/python-modules/remctl/default.nix
+++ b/pkgs/development/python-modules/remctl/default.nix
@@ -1,9 +1,6 @@
 {
-  lib,
   buildPythonPackage,
-  pythonOlder,
   remctl-c, # remctl from pkgs, not from pythonPackages
-  typing,
 }:
 
 buildPythonPackage {
@@ -17,6 +14,4 @@ buildPythonPackage {
   setSourceRoot = "sourceRoot=$(echo */python)";
 
   buildInputs = [ remctl-c ];
-
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.5") [ typing ];
 }
