From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {libkiwix,kiwix-tools}: enable builds on darwin
Date: Mon, 09 Mar 2026 19:58:13 +0000
Message-ID: <498333.patch.df43733787ef@nixpkgs.nixlore.dev>
In-Reply-To: <498333@nixpkgs.nixlore.dev>
References: <498333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498333/commits/df43733787ef6e2a9da6d1e4d1762e0b141e5493
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages build and work perfectly on macOS without any
modification, with the exception of enabling local networking on Darwin
for kiwix-serve tests. Tested directly on aarch64-darwin, and for
x86_64-darwin via Rosetta 2.
---
 pkgs/by-name/ki/kiwix-tools/package.nix | 2 +-
 pkgs/by-name/li/libkiwix/package.nix    | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kiwix-tools/package.nix b/pkgs/by-name/ki/kiwix-tools/package.nix
index e858ce533e40..6fa4c4f33dc5 100644
--- a/pkgs/by-name/ki/kiwix-tools/package.nix
+++ b/pkgs/by-name/ki/kiwix-tools/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://kiwix.org";
     changelog = "https://github.com/kiwix/kiwix-tools/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ colinsane ];
   };
 })
diff --git a/pkgs/by-name/li/libkiwix/package.nix b/pkgs/by-name/li/libkiwix/package.nix
index 8f37f8a5c5a4..b5c02f1965f5 100644
--- a/pkgs/by-name/li/libkiwix/package.nix
+++ b/pkgs/by-name/li/libkiwix/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  # Required for server tests on Darwin
+  __darwinAllowLocalNetworking = true;
 
   postPatch = ''
     patchShebangs scripts
@@ -65,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://kiwix.org";
     changelog = "https://github.com/kiwix/libkiwix/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ colinsane ];
   };
 })
