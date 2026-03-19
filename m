From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeys-audio: add an updater script, drop `-std=` override
Date: Thu, 19 Mar 2026 06:34:29 +0000
Message-ID: <501232.patch.1c305889674f@nixpkgs.nixlore.dev>
In-Reply-To: <501232@nixpkgs.nixlore.dev>
References: <501232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501232/commits/1c305889674f4dc5b386afe2c5721c7cd6a8ae74
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index 8eda027c4488..4765ce394f6c 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   cmake,
+  writeScript,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,15 +16,24 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Otherwise, >> related build errors are encountered
-    "-std=c++11"
-  ];
-
   nativeBuildInputs = [
     cmake
   ];
 
+  passthru = {
+    updateScript = writeScript "update-monkeys-audio" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+      set -eu -o pipefail
+
+      # Expect the text in format of "Monkey's Audio 12.58 SDK"'.
+      newVersion="$(curl -s https://monkeysaudio.com/developers.html |
+        pcregrep -o1 "Monkey's Audio ([0-9.]+) SDK")"
+      update-source-version ${finalAttrs.pname} "$newVersion"
+    '';
+  };
+
   meta = {
     description = "APE codec and decompressor";
     platforms = lib.platforms.linux;
