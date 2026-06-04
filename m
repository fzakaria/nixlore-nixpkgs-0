From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro: rename conflicting src attribute
Date: Thu, 04 Jun 2026 20:27:39 +0000
Message-ID: <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
In-Reply-To: <528116@nixpkgs.nixlore.dev>
References: <528116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528116/commits/d4fb7e627b18a196aee52668017cefc64bcdf99b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
