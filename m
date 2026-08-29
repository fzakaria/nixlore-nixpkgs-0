From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.lomiri-mediaplayer-app: Get checkPhase working
Date: Sat, 29 Aug 2026 01:29:37 +0000
Message-ID: <557573.patch.ca78a33f3e7d@nixpkgs.nixlore.dev>
In-Reply-To: <557573@nixpkgs.nixlore.dev>
References: <557573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557573/commits/ca78a33f3e7d51b5af96be2ab05ed56c879593b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed llvmpipe for LUITK shenanigans.
---
 .../lomiri/applications/lomiri-mediaplayer-app/default.nix   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
index 0697c3335096..8cd7cc9e6600 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
@@ -10,6 +10,7 @@
   lomiri-action-api,
   lomiri-content-hub,
   lomiri-ui-toolkit,
+  mesa,
   pkg-config,
   qtbase,
   qtdeclarative,
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   nativeCheckInputs = [
+    mesa.llvmpipeHook # ShapeMaterial needs an OpenGL context: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/35
     qtdeclarative # qmltestrunner
     xvfb-run
   ];
@@ -78,8 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ (lib.cmakeBool "ENABLE_AUTOPILOT" false) ];
 
-  # Only test segfaults in Nix sandbox, see LSS for details
-  doCheck = false;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   preCheck =
     let
