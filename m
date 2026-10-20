From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] orca-slicer: share pname, version and meta from package.nix
Date: Tue, 20 Oct 2026 20:21:32 +0000
Message-ID: <576533.patch.64a7c5435ce1@nixpkgs.nixlore.dev>
In-Reply-To: <576533@nixpkgs.nixlore.dev>
References: <576533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576533/commits/64a7c5435ce14cf1767b55b8bd8385ece21b0a3b
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/linux.nix   | 26 +++++----------------
 pkgs/by-name/or/orca-slicer/package.nix | 31 ++++++++++++++++++++++++-
 2 files changed, 36 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/or/orca-slicer/linux.nix b/pkgs/by-name/or/orca-slicer/linux.nix
index 44a3ceb94b70..318902153609 100644
--- a/pkgs/by-name/or/orca-slicer/linux.nix
+++ b/pkgs/by-name/or/orca-slicer/linux.nix
@@ -1,4 +1,7 @@
 {
+  pname,
+  version,
+  meta,
   clangStdenv,
   lib,
   binutils,
@@ -38,8 +41,8 @@
   wxwidgets_3_3,
   libx11,
   libnoise,
-  withSystemd ? clangStdenv.hostPlatform.isLinux,
-  withNvidiaGLWorkaround ? false,
+  withSystemd,
+  withNvidiaGLWorkaround,
 }:
 let
   wxGTK' =
@@ -61,8 +64,7 @@ in
 # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
 # with --cores 32 on clang).
 clangStdenv.mkDerivation (finalAttrs: {
-  pname = "orca-slicer";
-  version = "2.4.2";
+  inherit pname version meta;
 
   src = fetchFromGitHub {
     owner = "OrcaSlicer";
@@ -243,20 +245,4 @@ clangStdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     rm $out/LICENSE.txt
   '';
-
-  meta = {
-    description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
-    homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
-    changelog = "https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      zhaofengli
-      ovlach
-      pinpox
-      liberodark
-      zraexy
-    ];
-    mainProgram = "orca-slicer";
-    platforms = lib.platforms.linux;
-  };
 })
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index e4265cb113f9..fbabb04cc611 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -1,7 +1,36 @@
 {
+  lib,
   stdenvNoCC,
   callPackage,
   withSystemd ? stdenvNoCC.hostPlatform.isLinux,
   withNvidiaGLWorkaround ? false,
 }:
-callPackage ./linux.nix { inherit withSystemd withNvidiaGLWorkaround; }
+let
+  pname = "orca-slicer";
+  version = "2.4.2";
+
+  meta = {
+    description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
+    homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
+    changelog = "https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      zhaofengli
+      ovlach
+      pinpox
+      liberodark
+      zraexy
+    ];
+    mainProgram = "orca-slicer";
+    platforms = lib.platforms.linux;
+  };
+in
+callPackage ./linux.nix {
+  inherit
+    pname
+    version
+    meta
+    withSystemd
+    withNvidiaGLWorkaround
+    ;
+}
