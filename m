From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/43] python3Packages.annoted-types: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:54 +0000
Message-ID: <481332.patch.365fa3bb5747@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/365fa3bb574731e7b7f53185b4fb84ccfde6530b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/annotated-types/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/annotated-types/default.nix b/pkgs/development/python-modules/annotated-types/default.nix
index 2b64feac5ce9..c04c80bb2f8b 100644
--- a/pkgs/development/python-modules/annotated-types/default.nix
+++ b/pkgs/development/python-modules/annotated-types/default.nix
@@ -3,9 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  typing-extensions,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -22,8 +20,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ hatchling ];
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ typing-extensions ];
-
   pythonImportsCheck = [ "annotated_types" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
