From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chow-kick: fix build for GCC 15
Date: Fri, 02 Jan 2026 00:27:58 +0000
Message-ID: <476083.patch.aa80bf96ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <476083@nixpkgs.nixlore.dev>
References: <476083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476083/commits/aa80bf96ee8d386513f81648f3bf886cc46614b1
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chow-kick/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/ch/chow-kick/package.nix b/pkgs/by-name/ch/chow-kick/package.nix
index b65941f8d089..fb4716d53c96 100644
--- a/pkgs/by-name/ch/chow-kick/package.nix
+++ b/pkgs/by-name/ch/chow-kick/package.nix
@@ -55,6 +55,23 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # Fix width/height naming in chowdsp_GraphicsHelpers.h
+    substituteInPlace modules/chowdsp_utils/modules/common/chowdsp_core/DataStructures/chowdsp_GraphicsHelpers.h --replace-fail \
+      'position.y += r.h;' \
+      'position.y += r.height;'
+
+    substituteInPlace modules/chowdsp_utils/modules/common/chowdsp_core/DataStructures/chowdsp_GraphicsHelpers.h --replace-fail \
+      'height -= r.h;' \
+      'height -= r.height;'
+
+    substituteInPlace modules/chowdsp_utils/modules/common/chowdsp_core/DataStructures/chowdsp_GraphicsHelpers.h --replace-fail \
+      'position.x += r.w;' \
+      'position.x += r.width;'
+
+    substituteInPlace modules/chowdsp_utils/modules/common/chowdsp_core/DataStructures/chowdsp_GraphicsHelpers.h --replace-fail \
+      'width -= r.w;' \
+      'width -= r.width;'
+
     substituteInPlace modules/chowdsp_wdf/CMakeLists.txt --replace-fail \
       'cmake_minimum_required(VERSION 3.1)' \
       'cmake_minimum_required(VERSION 4.0)'
