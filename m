From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/43] or-tools: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:49 +0000
Message-ID: <481332.patch.ce5793b8e695@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/ce5793b8e695053d2da89d262f038624ef5ad7a0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/or-tools/package.nix         | 1 -
 pkgs/by-name/or/or-tools/pybind11-2.13.6.nix | 3 ---
 2 files changed, 4 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 254ea0faadc4..c2f7071a90fe 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -43,7 +43,6 @@ let
       ninja
       numpy
       pytestCheckHook
-      pythonOlder
       setuptools
       ;
     python = python3;
diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
index 048ed89f5632..0ba3cd381c66 100644
--- a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
@@ -5,7 +5,6 @@
   stdenv,
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -16,7 +15,6 @@
   catch2,
   numpy,
   pytestCheckHook,
-  libxcrypt,
   makeSetupHook,
 }:
 let
@@ -51,7 +49,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
   propagatedNativeBuildInputs = [ setupHook ];
 
   dontUseCmakeBuildDir = true;
