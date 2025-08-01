From: "mivorasu" <mivorasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] buzztrax: unstable-2022-01-26 -> 0.11.0-unstable-2024-03-02
Date: Fri, 01 Aug 2025 20:22:41 +0000
Message-ID: <430209.patch.0bf32e2c7f9f@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/0bf32e2c7f9f53ff611d440d276eb11a2a4d8173
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buzztrax/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buzztrax/package.nix b/pkgs/by-name/bu/buzztrax/package.nix
index 35795e6cdaed..e23e2dd81fc0 100644
--- a/pkgs/by-name/bu/buzztrax/package.nix
+++ b/pkgs/by-name/bu/buzztrax/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "buzztrax";
-  version = "unstable-2022-01-26";
+  version = "0.11.0-unstable-2024-03-02";
 
   src = fetchFromGitHub {
     owner = "Buzztrax";
     repo = "buzztrax";
-    rev = "833287c6a06bddc922cd346d6f0fcec7a882aee5";
-    hash = "sha256-iI6m+zBWDDBjmeuU9Nm4aIbEKfaPe36APPktdjznQpU=";
+    rev = "4bb66d9d9870e1e56ce1f0e97bb58a0c627356d3";
+    hash = "sha256-AV/tYru9WhGbi6IlQEf42EN8b0pNAYblLUZ+fXpOFRI=";
   };
 
   postPatch = ''
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
 
   # 'g_memdup' is deprecated: Use 'g_memdup2' instead
   env.NIX_CFLAGS_COMPILE =
-    "-Wno-error=deprecated-declarations"
+    "-Wno-error=deprecated-declarations -Wno-error=incompatible-pointer-types"
     # Suppress incompatible function pointer error in clang due to libxml2 2.12 const changes
     + lib.optionalString stdenv.cc.isClang " -Wno-error=incompatible-function-pointer-types";
 
