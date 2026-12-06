From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symengine: 0.14.0 -> 0.15.0
Date: Sun, 06 Dec 2026 08:45:17 +0000
Message-ID: <598253.patch.ad3145fe43a6@nixpkgs.nixlore.dev>
In-Reply-To: <598253@nixpkgs.nixlore.dev>
References: <598253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598253/commits/ad3145fe43a69dcab5736531f86206bc8372d977
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/symengine/symengine/compare/v0.14.0...v0.15.0
---
 pkgs/by-name/sy/symengine/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sy/symengine/package.nix b/pkgs/by-name/sy/symengine/package.nix
index 5b55cbe4a867..fb895763c767 100644
--- a/pkgs/by-name/sy/symengine/package.nix
+++ b/pkgs/by-name/sy/symengine/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   gmp,
   flint,
@@ -13,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "symengine";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "symengine";
     repo = "symengine";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WriVcYt3fkObR2U4J6a4KGGc2HgyyFyFpdrwxBD+AHA=";
+    hash = "sha256-+CTOqD2RITDk1Q3g/00kqcjmoGyCiL4ue7wAtf8Ud2w=";
   };
 
   outputs = [
@@ -27,18 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  # upgrade supported cmake version in SymEngineConfig.cmake
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/symengine/symengine/commit/c149b874b8ff947e51e8e58670a0d37daf588f86.patch?full_index=1";
-      hash = "sha256-LqkJRPdsbE8OE8G6AkpWX9B+GqnOQjUNPHpKKIcCL3Q=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/symengine/symengine/commit/186f72e208220efd12362c336a49378076f63f30.patch?full_index=1";
-      hash = "sha256-CuQra9K3MTxm8M0bt3LooJz9HgW0/Jy6ydRBCvEgkO4=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
