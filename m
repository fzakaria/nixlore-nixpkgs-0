From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-alias: cleanup, adopt
Date: Fri, 20 Feb 2026 03:32:13 +0000
Message-ID: <492348.patch.f3ce2310e3d4@nixpkgs.nixlore.dev>
In-Reply-To: <492348@nixpkgs.nixlore.dev>
References: <492348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492348/commits/f3ce2310e3d4a37d38c8d5cd84bf1094e2fb1021
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-alias/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/font-alias/package.nix b/pkgs/by-name/fo/font-alias/package.nix
index 7ce6cb893415..f9f12103032c 100644
--- a/pkgs/by-name/fo/font-alias/package.nix
+++ b/pkgs/by-name/fo/font-alias/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitLab,
   gitUpdater,
   autoreconfHook,
@@ -8,7 +8,7 @@
   util-macros,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "font-alias";
   version = "1.0.5";
 
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       cronyx
       mit
     ];
-    maintainers = [ ];
-    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ qweered ];
   };
 })
