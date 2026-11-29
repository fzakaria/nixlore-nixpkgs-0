From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headlamp: build Darwin bundle
Date: Sun, 29 Nov 2026 06:15:37 +0000
Message-ID: <594907.patch.47f0851ca22a@nixpkgs.nixlore.dev>
In-Reply-To: <594907@nixpkgs.nixlore.dev>
References: <594907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594907/commits/47f0851ca22ab5f33afdfdbfa2aabc586b26682d
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headlamp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
index 6a5fef440f67..6389176a8178 100644
--- a/pkgs/by-name/he/headlamp/package.nix
+++ b/pkgs/by-name/he/headlamp/package.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   buildNpmPackage,
   headlamp-server,
   headlamp-frontend,
@@ -6,6 +8,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  desktopToDarwinBundle,
 }:
 
 buildNpmPackage {
@@ -30,6 +33,9 @@ buildNpmPackage {
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
 
   desktopItems = [
