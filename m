From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] isync: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:41 +0000
Message-ID: <528188.patch.aa7dbe4bf375@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/aa7dbe4bf375e86d38ce994aa36849ec9fa890b1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
index 415b9fe4a2d1..0812aafe0514 100644
--- a/pkgs/by-name/in/insync/package.nix
+++ b/pkgs/by-name/in/insync/package.nix
@@ -12,7 +12,7 @@
   libgcrypt,
   xkeyboard_config,
   libthai,
-  libsForQt5,
+  qt5,
 }:
 
 let
@@ -36,7 +36,7 @@ let
     nativeBuildInputs = [
       dpkg
       autoPatchelfHook
-      libsForQt5.qt5.wrapQtAppsHook
+      qt5.wrapQtAppsHook
     ];
 
     buildInputs = [
@@ -46,7 +46,7 @@ let
       libgcrypt
       libthai
     ]
-    ++ (with libsForQt5; [ qt5.qtvirtualkeyboard ]);
+    ++ [ qt5.qtvirtualkeyboard ];
 
     installPhase = ''
       runHook preInstall
