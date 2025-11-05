From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] lxqt.libfm-qt: 2.2.0 -> 2.3.0
Date: Wed, 05 Nov 2025 22:43:11 +0000
Message-ID: <458971.patch.e7e1c0538764@nixpkgs.nixlore.dev>
In-Reply-To: <458971@nixpkgs.nixlore.dev>
References: <458971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458971/commits/e7e1c05387647e83e4e08597504f1ee3ed213425
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/libfm-qt/compare/2.2.0...2.3.0
---
 pkgs/desktops/lxqt/libfm-qt/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 1bbec0fcda3b..16c946f919be 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   libXdmcp,
   libexif,
@@ -16,7 +15,7 @@
   qttools,
   wrapQtAppsHook,
   gitUpdater,
-  version ? "2.2.0",
+  version ? "2.3.0",
   qtx11extras ? null,
 }:
 
@@ -31,21 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash =
       {
         "1.4.0" = "sha256-QxPYSA7537K+/dRTxIYyg+Q/kj75rZOdzlUsmSdQcn4=";
-        "2.2.0" = "sha256-xLXHwrcMJ8PObZ2qWVZTf9FREcjUi5qtcCJgNHj391Q=";
+        "2.3.0" = "sha256-A0kBwLiPvHIsJWQvg6lwb5lrojU8oDDQYHuC2pTXdPc=";
       }
       ."${finalAttrs.version}";
   };
 
-  patches = lib.optionals (finalAttrs.version == "2.2.0") [
-    # fix build against Qt >= 6.10 (https://github.com/lxqt/libfm-qt/pull/1060)
-    # TODO: drop when upgrading beyond version 2.2.0
-    (fetchpatch {
-      name = "cmake-fix-build-with-Qt-6.10.patch";
-      url = "https://github.com/lxqt/libfm-qt/commit/3bcbae5831f5ce3d2f06dc370f0c2ad0026ae82a.patch";
-      hash = "sha256-nTuPXlkP7AzC8R4OHfQx6/kxPsDjaw7tGzQGyiYqQSQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
