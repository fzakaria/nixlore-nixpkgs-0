From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro: rename conflicting src attribute
Date: Sat, 22 Aug 2026 07:39:40 +0000
Message-ID: <555316.patch.25ce43c9b933@nixpkgs.nixlore.dev>
In-Reply-To: <555316@nixpkgs.nixlore.dev>
References: <555316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555316/commits/25ce43c9b9332b7fbb5301463dc188ba05df6724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4fb7e627b18a196aee52668017cefc64bcdf99b)
---
 pkgs/by-name/ba/balatro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 0b7e85ad56e7..fa241abe5e30 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -10,7 +10,7 @@
   makeWrapper,
   makeDesktopItem,
   requireFile,
-  src ? null,
+  overriddenSrc ? null,
   withMods ? true,
   withBridgePatch ? true,
   withLinuxPatch ? true,
@@ -20,11 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.1o";
 
   src =
-    if src != null then
-      src
+    if overriddenSrc != null then
+      overriddenSrc
     else
       requireFile {
-        name = "Balatro-${finalAttrs.version}.exe";
+        name = "Balatro.exe";
         url = "https://store.steampowered.com/app/2379780/Balatro/";
         message = ''
           You must own Balatro in order to install it with Nix.  The Steam,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
           pass the resulting path to override:
 
             balatro.override {
-              src = /nix/store/g44bp7ymc7qlkfv5f03b55cgs1wdmkzl-com.playstack.balatro.android.apk;
+              overriddenSrc = /nix/store/g44bp7ymc7qlkfv5f03b55cgs1wdmkzl-com.playstack.balatro.android.apk;
             }
         '';
         # Use `nix --extra-experimental-features nix-command hash file --sri --type sha256` to get the correct hash
