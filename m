From: "Lucas Chiesa" <lucas.chiesa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glitchtip.glitchtip-rust: build with system libs
Date: Mon, 09 Nov 2026 21:59:56 +0000
Message-ID: <585728.patch.67b26d2b4707@nixpkgs.nixlore.dev>
In-Reply-To: <585728@nixpkgs.nixlore.dev>
References: <585728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585728/commits/67b26d2b470778e7661d92e8c5e8afc5319ba780
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gl/glitchtip/glitchtip-rust.nix | 9 +++++++++
 pkgs/by-name/gl/glitchtip/package.nix        | 3 ++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
index 49673167c3a3..2674542a5346 100644
--- a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
+++ b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
@@ -1,9 +1,12 @@
 {
   lib,
+  aws-lc,
   buildPythonPackage,
   django-vpg,
   fetchFromGitLab,
+  pkg-config,
   rustPlatform,
+  zstd,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -24,10 +27,16 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
   dependencies = [ django-vpg ];
 
   pythonImportsCheck = [ "gt_rust" ];
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index a8af415f41cf..f973025f15d7 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   makeWrapper,
   nixosTests,
+  zstd,
 }:
 
 let
@@ -15,7 +16,7 @@ let
     packageOverrides = final: prev: {
       django = final.django_6;
       django-allauth-async = final.callPackage ./django-allauth-async.nix { };
-      glitchtip-rust = final.callPackage ./glitchtip-rust.nix { };
+      glitchtip-rust = final.callPackage ./glitchtip-rust.nix { inherit zstd; };
       # Necessary until glitchtip works with mcp 2.x
       mcp = final.mcp_1;
     };
