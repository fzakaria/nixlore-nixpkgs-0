From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linphonePackages.bc-ispell: fix static build
Date: Mon, 05 Oct 2026 19:05:58 +0000
Message-ID: <570584.patch.27ae5bb4af5d@nixpkgs.nixlore.dev>
In-Reply-To: <570584@nixpkgs.nixlore.dev>
References: <570584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570584/commits/27ae5bb4af5d469c1adccb171a48adecebcc863c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMakeLists.txt hardcodes add_library(... SHARED ...), so the
ENABLE_STATIC/BUILD_SHARED_LIBS flags had no effect and pkgsStatic
failed to link a shared library against static musl. Drop the SHARED
keyword so BUILD_SHARED_LIBS decides, and set it from isStatic.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../instant-messengers/linphone/bc-ispell/default.nix  | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
index 260480c23b5f..cc420a8a97bf 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
@@ -28,9 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     ./install-config-files.patch
   ];
 
+  # Let BUILD_SHARED_LIBS pick the library type instead of forcing SHARED
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_library(''${ISPELL_TARGET_NAME} SHARED' 'add_library(''${ISPELL_TARGET_NAME}'
+  '';
+
   cmakeFlags = [
-    "-DENABLE_STATIC=NO"
-    "-DBUILD_SHARED_LIBS=ON"
+    (lib.cmakeBool "ENABLE_STATIC" stdenv.hostPlatform.isStatic)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
   nativeBuildInputs = [ cmake ];
