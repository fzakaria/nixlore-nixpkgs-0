From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/43] python3Packages.iso4217: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:02 +0000
Message-ID: <481332.patch.7ffceffe0594@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/7ffceffe0594968611d4b08eab8ee873c0cbcb71
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso4217/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/iso4217/default.nix b/pkgs/development/python-modules/iso4217/default.nix
index 92f1ec0d685d..1750ab27d75d 100644
--- a/pkgs/development/python-modules/iso4217/default.nix
+++ b/pkgs/development/python-modules/iso4217/default.nix
@@ -3,10 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
-  importlib-resources,
   pytestCheckHook,
   python,
-  pythonOlder,
   setuptools,
 }:
 let
@@ -30,8 +28,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = lib.optionals (pythonOlder "3.9") [ importlib-resources ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   preBuild = ''
