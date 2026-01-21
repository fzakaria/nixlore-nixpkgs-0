From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nominal-streaming: move src from let into package def
Date: Wed, 21 Jan 2026 15:38:34 +0000
Message-ID: <482317.patch.b0d741aa19d0@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/b0d741aa19d073b391a829cd3f92b5c80732d988
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nominal-streaming/default.nix             | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
index edd48239fbb0..751bb5ba1a7c 100644
--- a/pkgs/development/python-modules/nominal-streaming/default.nix
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -2,21 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  python-dateutil,
+  openssl,
   pkg-config,
+  python-dateutil,
   rustPlatform,
   typing-extensions,
-  openssl,
 }:
-let
-  version = "0.5.8";
-  nominal-streaming-src = fetchFromGitHub {
-    owner = "nominal-io";
-    repo = "nominal-streaming";
-    tag = "v${version}";
-    hash = "sha256-Lp4WziVtqYKpew8VhviKbImhMjXAeIZlxj/uEV9wqdE=";
-  };
-in
 
 # Nominal packages should be updated together
 # to ensure compatibility.
@@ -26,7 +17,12 @@ buildPythonPackage rec {
   version = "0.5.8";
   pyproject = true;
 
-  src = nominal-streaming-src;
+  src = fetchFromGitHub {
+    owner = "nominal-io";
+    repo = "nominal-streaming";
+    tag = "v${version}";
+    hash = "sha256-Lp4WziVtqYKpew8VhviKbImhMjXAeIZlxj/uEV9wqdE=";
+  };
   sourceRoot = "source/py-nominal-streaming";
 
   patchPhase = ''
@@ -41,7 +37,7 @@ buildPythonPackage rec {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    src = nominal-streaming-src;
+    inherit src;
     patches = [ ];
     hash = "sha256-xjanEdZpX2kWJqi0dYXuvoJem9MBTWoU12uAzajsj84=";
   };
