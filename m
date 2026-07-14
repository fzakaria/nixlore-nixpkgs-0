From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtspeech: fix build on Darwin
Date: Tue, 14 Jul 2026 00:48:16 +0000
Message-ID: <541644.patch.23c83f33eca0@nixpkgs.nixlore.dev>
In-Reply-To: <541644@nixpkgs.nixlore.dev>
References: <541644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541644/commits/23c83f33eca0e330ce1304cc5d9fdfe8bad7b538
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtspeech.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
index 4867bcaf7ee9..f87953f6fe81 100644
--- a/pkgs/development/libraries/qt-6/modules/qtspeech.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
@@ -2,6 +2,7 @@
   qtModule,
   lib,
   stdenv,
+  llvmPackages,
   qtbase,
   qtmultimedia,
   pkg-config,
@@ -12,7 +13,10 @@
 
 qtModule {
   pname = "qtspeech";
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.lld ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     flite
     alsa-lib
@@ -22,4 +26,9 @@ qtModule {
     qtbase
     qtmultimedia
   ];
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Work around ld64's libc++ hardening issue.
+    # TODO: Remove once #536365 reaches this branch.
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
 }
