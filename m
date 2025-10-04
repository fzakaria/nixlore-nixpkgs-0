From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qt6.qtwebengine: replace revert with better patch from upstream
Date: Sat, 04 Oct 2025 10:36:29 +0000
Message-ID: <448506.patch.7af8904b5fc7@nixpkgs.nixlore.dev>
In-Reply-To: <448506@nixpkgs.nixlore.dev>
References: <448506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448506/commits/7af8904b5fc7859e54d8870bb8b8d415b3905733
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 631c6a2ff2f69bdeb5fad7f33f90d8a02374bb1d)
---
 .../libraries/qt-6/modules/qtwebengine/default.nix     | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 45fdbb8da878..6e8feb34a551 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -115,13 +115,11 @@ qtModule {
     # Reproducibility QTBUG-136068
     ./gn-object-sorted.patch
 
-    # Revert "Create EGLImage with eglCreateDRMImageMESA() for exporting dma_buf"
-    # Mesa 25.2 dropped eglCreateDRMImageMESA, so this no longer works.
-    # There are better ways to do this, but this is the easy fix for now.
+    # Fix GPU rendering with Mesa 25.2
+    # https://bugreports.qt.io/browse/QTBUG-139424
     (fetchpatch {
-      url = "https://invent.kde.org/qt/qt/qtwebengine/-/commit/ddcd30454aa6338d898c9d20c8feb48f36632e16.diff";
-      revert = true;
-      hash = "sha256-ht7C3GIEaPtmMGLzQKOtMqE9sLKdqqYCgi/W6b430YU=";
+      url = "https://invent.kde.org/qt/qt/qtwebengine/-/commit/3cc88e0f85113e38ccb1bfdadb7d150c2389b1bc.diff";
+      hash = "sha256-5tKZ6b93VP4mKVc7jctrbW5Ktl+4Mjxw6bK1ajY62zQ=";
     })
   ];
 
