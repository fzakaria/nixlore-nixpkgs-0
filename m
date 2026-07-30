From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eepers: fix build on non-linux platforms
Date: Thu, 30 Jul 2026 12:51:05 +0000
Message-ID: <547393.patch.330e37ffc838@nixpkgs.nixlore.dev>
In-Reply-To: <547393@nixpkgs.nixlore.dev>
References: <547393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547393/commits/330e37ffc838b2ce5c4fe9e548f8acf21a5fc026
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ee/eepers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ee/eepers/package.nix b/pkgs/by-name/ee/eepers/package.nix
index 78d4bcb413a0..8cd76c1f7bfc 100644
--- a/pkgs/by-name/ee/eepers/package.nix
+++ b/pkgs/by-name/ee/eepers/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       -Wall \
       -Wextra \
       -gnat2012 \
-      -o eepers-linux eepers.adb \
+      -o eepers eepers.adb \
       -bargs \
       -largs -lraylib -lm \
       -pthread
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.isLinux ''
     patchelf $out/bin/eepers \
       --add-needed libwayland-client.so \
       --add-needed libwayland-cursor.so \
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/bin
-    cp ./eepers-linux $out/bin/eepers
+    cp ./eepers $out/bin/eepers
 
     cp -r ./assets $out/
 
