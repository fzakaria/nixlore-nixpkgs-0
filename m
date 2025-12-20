From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solarus: 2.0.1 -> 2.0.2
Date: Sat, 20 Dec 2025 17:50:44 +0000
Message-ID: <472768.patch.54232757b548@nixpkgs.nixlore.dev>
In-Reply-To: <472768@nixpkgs.nixlore.dev>
References: <472768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472768/commits/54232757b5484089a77fbfe282d7aef639e764de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 103cad409a6cf3bd8f6f7fb8af153e4b43520d56)
---
 .../by-name/so/solarus-launcher/github-fetches.patch | 12 ++++++------
 pkgs/by-name/so/solarus/package.nix                  |  9 ++++++---
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/so/solarus-launcher/github-fetches.patch b/pkgs/by-name/so/solarus-launcher/github-fetches.patch
index 001b2dd62ddd..5d0a8fb3bdbb 100644
--- a/pkgs/by-name/so/solarus-launcher/github-fetches.patch
+++ b/pkgs/by-name/so/solarus-launcher/github-fetches.patch
@@ -3,31 +3,31 @@ index d2927668e..dc8309de2 100644
 --- a/cmake/addDependencies.cmake
 +++ b/cmake/addDependencies.cmake
 @@ -20,8 +20,7 @@ include(FetchContent)
- 
+
  # Qlementine-Icons: an SVG icon library made for Qt.
  FetchContent_Declare(qlementine-icons
 -  GIT_REPOSITORY "https://github.com/oclero/qlementine-icons.git"
--  GIT_TAG v1.8.0
+-  GIT_TAG v1.13.0
 +  SOURCE_DIR "@qlementine-icons-src@"
    EXCLUDE_FROM_ALL
  )
  FetchContent_MakeAvailable(qlementine-icons)
 @@ -34,8 +33,7 @@ set_target_properties(qlementine-icons
- 
+
  # Qlementine: the QStyle library to have a modern look n' feel.
  FetchContent_Declare(qlementine
 -  GIT_REPOSITORY "https://github.com/oclero/qlementine.git"
--  GIT_TAG v1.2.1
+-  GIT_TAG v1.4.1
 +  SOURCE_DIR "@qlementine-src@"
    EXCLUDE_FROM_ALL
  )
  FetchContent_MakeAvailable(qlementine)
 @@ -48,8 +46,7 @@ set_target_properties(qlementine
- 
+
  # QtAppInstanceManager: a library to manage multiple instances of a Qt application.
  FetchContent_Declare(QtAppInstanceManager
 - GIT_REPOSITORY "https://github.com/oclero/qtappinstancemanager.git"
-- GIT_TAG v1.3.0
+- GIT_TAG v1.3.1
 +  SOURCE_DIR "@qtappinstancemanager-src@"
   EXCLUDE_FROM_ALL
  )
diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index f1e2f96d63df..0045542a73fa 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  nix-update-script,
   cmake,
   ninja,
   luajit,
@@ -21,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solarus";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
     repo = "solarus";
-    rev = "e70e3df7369d690615fc4c9b3f8dfa00066c5e87";
-    hash = "sha256-NOHv4b+r2WnyHEVLtcox+8+3Q3TtSDHB7vpKSTDHVKM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KkklmukX4qDni1SY002YvIB/LR03b9zSIBSIWVaMC5U=";
   };
 
   outputs = [
@@ -62,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit solarus-quest-editor solarus-launcher;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Zelda-like ARPG game engine";
     longDescription = ''
