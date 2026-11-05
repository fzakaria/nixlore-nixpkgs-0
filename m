From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] blender: improve handling of overridden inputs
Date: Thu, 05 Nov 2026 03:48:43 +0000
Message-ID: <583448.patch.3bb594a2fd60@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/3bb594a2fd605432da5a2cb7556a4c967b0e959b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv` and `libdecor` from the inputs should never be used as-is
except for their redefinition. Because of how Nix works, cannot do e.g.
`let stdenv = stdenv;`, so instead chain `let`s to allow shadowing. An
alternative is doing `{ stdenv, ... }@args: let stdenv = args.stdenv`,
but that has the downside that some static analysis cannot understand
that `stdenv` fn param is used.
---
 pkgs/by-name/bl/blender/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 172fd2817a1d..b58895ff4098 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -99,6 +99,16 @@
 let
   stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 
+  libdecor' = libdecor.overrideAttrs (old: {
+    # Blender uses private APIs, need to patch to expose them
+    patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
+  });
+in
+
+let
+  stdenv = stdenv';
+  libdecor = libdecor';
+
   embreeSupport =
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
   openImageDenoiseSupport =
@@ -111,11 +121,6 @@ let
     opensubdiv = old.opensubdiv.override { inherit cudaSupport; };
   });
 
-  libdecor' = libdecor.overrideAttrs (old: {
-    # Blender uses private APIs, need to patch to expose them
-    patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
-  });
-
   # See build_files/config/pipeline_config.yaml in upstream source for version
   optix = fetchFromGitHub {
     owner = "NVIDIA";
@@ -125,7 +130,7 @@ let
   };
 in
 
-stdenv'.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
   version = "5.2.3";
 
@@ -358,7 +363,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optionals openUsdSupport [ pyPkgsOpenusd ]
   ++ lib.optionals waylandSupport [
     dbus
-    libdecor'
+    libdecor
     libffi
     libxkbcommon
     wayland
