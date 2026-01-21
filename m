From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois.postula@fslabs.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nominal-streaming: remove duplicate Rust hooks and unused dependencies
Date: Wed, 21 Jan 2026 15:38:28 +0000
Message-ID: <482317.patch.6df2f07e8063@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/6df2f07e80631cca5f844e9813337f9cc124c26d
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nominal-streaming/default.nix             | 20 +------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
index e27dea029dc0..8a4b32a7b8e8 100644
--- a/pkgs/development/python-modules/nominal-streaming/default.nix
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -5,10 +5,8 @@
   python-dateutil,
   pkg-config,
   rustPlatform,
-  setuptools,
   typing-extensions,
   openssl,
-  uv,
 }:
 let
   version = "0.5.8";
@@ -47,25 +45,9 @@ buildPythonPackage rec {
     patches = [ ];
     hash = "sha256-xjanEdZpX2kWJqi0dYXuvoJem9MBTWoU12uAzajsj84=";
   };
-  # cargoDeps = rustPlatform.importCargoLock {
-  #   lockFile = "${nominal-streaming-src}/Cargo.lock";
-  #   # hash = "sha256-xjanEdZpX2kWJqi0dYXuvoJem9MBTWoU12uAzajsj84=";
-  # };
-
-  build-system = [
-    setuptools
-    uv
-  ]
-  ++ (with rustPlatform; [
-    bindgenHook
-    cargoSetupHook
-    maturinBuildHook
-  ]);
-
   nativeBuildInputs = [
     pkg-config
-  ]
-  ++ (with rustPlatform; [
+  ] ++ (with rustPlatform; [
     bindgenHook
     cargoSetupHook
     maturinBuildHook
