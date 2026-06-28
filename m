From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/49] Revert "qtspeech: fix build on Darwin"
Date: Sun, 28 Jun 2026 16:54:46 +0000
Message-ID: <536365.patch.3bb4c65bd227@nixpkgs.nixlore.dev>
In-Reply-To: <536365@nixpkgs.nixlore.dev>
References: <536365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536365/commits/3bb4c65bd227287564913eabf63dbe48a197691e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ld64 issue has been fixed.

This reverts commit 23c83f33eca0e330ce1304cc5d9fdfe8bad7b538.
---
 pkgs/development/libraries/qt-6/modules/qtspeech.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
index f87953f6fe81..4867bcaf7ee9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtspeech.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
@@ -2,7 +2,6 @@
   qtModule,
   lib,
   stdenv,
-  llvmPackages,
   qtbase,
   qtmultimedia,
   pkg-config,
@@ -13,10 +12,7 @@
 
 qtModule {
   pname = "qtspeech";
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.lld ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     flite
     alsa-lib
@@ -26,9 +22,4 @@ qtModule {
     qtbase
     qtmultimedia
   ];
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    # Work around ld64's libc++ hardening issue.
-    # TODO: Remove once #536365 reaches this branch.
-    NIX_CFLAGS_LINK = "-fuse-ld=lld";
-  };
 }
