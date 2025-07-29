From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] qt6.qtdeclarative: pick a patch from upstream
Date: Tue, 29 Jul 2025 06:03:26 +0000
Message-ID: <429274.patch.84001c0cc0be@nixpkgs.nixlore.dev>
In-Reply-To: <429274@nixpkgs.nixlore.dev>
References: <429274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429274/commits/84001c0cc0bedcea51b4e5b5f7cf76746be75a47
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 828aa9b7a5b238031a68397bc80115a8d24e6105)
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix        | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index fe554c46e2a3..a7d4e52b1531 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -10,6 +10,7 @@
   lib,
   pkgsBuildBuild,
   replaceVars,
+  fetchpatch,
 }:
 
 qtModule {
@@ -37,6 +38,11 @@ qtModule {
     })
     # add version specific QML import path
     ./use-versioned-import-path.patch
+    # This should make it into the 6.9.2 release.
+    (fetchpatch {
+      url = "https://invent.kde.org/qt/qt/qtdeclarative/-/commit/672e6777e8e6a8fd.diff";
+      hash = "sha256-nPczX6SHZPcdg7AqpRIwPCrcS3PId+Ibb0iPSiHUdaw=";
+    })
   ];
 
   preConfigure =
