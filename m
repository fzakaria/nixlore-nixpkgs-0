From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] python3Packages.pure-python-adb: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:34 +0000
Message-ID: <481668.patch.0ab9eb1115d9@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/0ab9eb1115d9324112695a6de19a9e5f254d3549
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pure-python-adb/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pure-python-adb/default.nix b/pkgs/development/python-modules/pure-python-adb/default.nix
index de63caf83b6f..f920e1dc5260 100644
--- a/pkgs/development/python-modules/pure-python-adb/default.nix
+++ b/pkgs/development/python-modules/pure-python-adb/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  pythonOlder,
   pytestCheckHook,
 }:
 
@@ -21,7 +20,7 @@ buildPythonPackage rec {
     async = [ aiofiles ];
   };
 
-  doCheck = pythonOlder "3.10"; # all tests result in RuntimeError on 3.10
+  doCheck = false; # all tests result in RuntimeError
 
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.async;
 
