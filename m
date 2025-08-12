From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vors: Sort all inputs
Date: Tue, 12 Aug 2025 18:41:36 +0000
Message-ID: <433161.patch.c7922c88d408@nixpkgs.nixlore.dev>
In-Reply-To: <433161@nixpkgs.nixlore.dev>
References: <433161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433161/commits/c7922c88d4089da43983b90b65c1657f4b60f138
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vors/package.nix | 33 ++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
index 4852cde0a6fa..c45192b2e6e5 100644
--- a/pkgs/by-name/vo/vors/package.nix
+++ b/pkgs/by-name/vo/vors/package.nix
@@ -1,19 +1,24 @@
 {
-  curl,
-  fetchurl,
   lib,
-  genericUpdater,
-  go,
-  perl,
   stdenv,
-  writeShellScript,
-  zstd,
-  pkg-config,
+  buildGoModule,
+  fetchurl,
+
+  # buildInputs
+  libogg,
   opusfile,
   sox,
-  libogg,
+
+  # nativeBuildInputs
   makeWrapper,
-  buildGoModule,
+  perl,
+  pkg-config,
+  zstd,
+
+  # updateScript
+  curl,
+  genericUpdater,
+  writeShellScript,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,16 +32,16 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
   buildInputs = [
-    opusfile
     libogg
+    opusfile
     sox
   ];
 
   nativeBuildInputs = [
-    zstd
-    pkg-config
-    perl
     makeWrapper
+    perl
+    pkg-config
+    zstd
   ];
 
   subPackages = [
