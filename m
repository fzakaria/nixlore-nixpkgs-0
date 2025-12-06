From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nextcloud-talk-desktop: use custom updateScript
Date: Sat, 06 Dec 2025 19:07:19 +0000
Message-ID: <468499.patch.8732de28e13a@nixpkgs.nixlore.dev>
In-Reply-To: <468499@nixpkgs.nixlore.dev>
References: <468499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468499/commits/8732de28e13a92e23f7296957a20549b60ab26d6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8db6f9f827987a7adcf171f9dddf00e6e2f1d756)
---
 .../ne/nextcloud-talk-desktop/package.nix     | 23 +++++++----
 .../ne/nextcloud-talk-desktop/update.py       | 39 +++++++++++++++++++
 2 files changed, 54 insertions(+), 8 deletions(-)
 create mode 100755 pkgs/by-name/ne/nextcloud-talk-desktop/update.py

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 52a6e6f0d247..2814cfea4287 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -21,13 +21,17 @@
   libglvnd,
   systemd,
   patchelf,
-  nix-update-script,
   undmg,
   makeWrapper,
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.0.4";
+  version = "2.0.4"; # Ensure both hashes (Linux and Darwin) are updated!
+
+  hashes = {
+    linux = "sha256-Nky3ws1UV0F4qjbBog53BjXkZ/ttTER/32NlB2ONJaE=";
+    darwin = "sha256-FgiUb2MNEqmbK4BphHQ7M2IeN7Vg1NQ9FR9UO4AfvNs=";
+  };
 
   # Only x86_64-linux is supported with Darwin support being universal
   sources = {
@@ -35,15 +39,20 @@ let
     # See https://github.com/nextcloud/talk-desktop?tab=readme-ov-file#%EF%B8%8F-prerequisites
     linux = fetchzip {
       url = "https://github.com/nextcloud-releases/talk-desktop/releases/download/v${version}/Nextcloud.Talk-linux-x64.zip";
-      hash = "sha256-Nky3ws1UV0F4qjbBog53BjXkZ/ttTER/32NlB2ONJaE=";
+      hash = hashes.linux;
       stripRoot = false;
     };
     darwin = fetchurl {
       url = "https://github.com/nextcloud-releases/talk-desktop/releases/download/v${version}/Nextcloud.Talk-macos-universal.dmg";
-      hash = "sha256-FgiUb2MNEqmbK4BphHQ7M2IeN7Vg1NQ9FR9UO4AfvNs=";
+      hash = hashes.darwin;
     };
   };
 
+  passthru = {
+    inherit hashes; # needed by updateScript
+    updateScript = ./update.py;
+  };
+
   meta = {
     description = "Nextcloud Talk Desktop Client";
     homepage = "https://github.com/nextcloud/talk-desktop";
@@ -55,7 +64,7 @@ let
   };
 
   linux = stdenv.mkDerivation (finalAttrs: {
-    inherit pname version;
+    inherit pname version passthru;
 
     src = sources.linux;
 
@@ -131,15 +140,13 @@ let
         "$out/opt/Nextcloud Talk-linux-x64/Nextcloud Talk"
     '';
 
-    passthru.updateScript = nix-update-script { };
-
     meta = meta // {
       platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;
     };
   });
 
   darwin = stdenv.mkDerivation (finalAttrs: {
-    inherit pname version;
+    inherit pname version passthru;
 
     src = sources.darwin;
 
diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/update.py b/pkgs/by-name/ne/nextcloud-talk-desktop/update.py
new file mode 100755
index 000000000000..21027bfc551d
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/update.py
@@ -0,0 +1,39 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 bash nix-update jq
+
+import subprocess
+from os.path import join, dirname
+
+# This will set the version correctly,
+# and will also set the hash for x86_64-linux.
+subprocess.run(["nix-update", "nextcloud-talk-desktop"])
+
+# Now get the hash for Darwin.
+# (It's the same for both Darwin platforms, and we don't support aarch64-linux).
+newVer = subprocess.run(
+  ["nix-instantiate", "--eval", "--raw", "-A", "nextcloud-talk-desktop.version"], capture_output=True, encoding="locale"
+).stdout
+
+darwinUrl = (
+  f"https://github.com/nextcloud-releases/talk-desktop/releases/download/v{newVer}/Nextcloud.Talk-macos-universal.dmg"
+)
+
+oldDarwinHash = subprocess.run(
+  ["nix-instantiate", "--eval", "--raw", "-A", f"nextcloud-talk-desktop.passthru.hashes.darwin"],
+  capture_output=True,
+  encoding="locale",
+).stdout
+
+newDarwinHash = subprocess.run(
+  ["bash", "-c", f"nix store prefetch-file {darwinUrl} --json | jq -r '.hash'"],
+  capture_output=True,
+  encoding="locale",
+).stdout.strip()  # Has a newline
+
+with open(join(dirname(__file__), "package.nix"), "r") as f:
+  txt = f.read()
+
+txt = txt.replace(oldDarwinHash, newDarwinHash)
+
+with open(join(dirname(__file__), "package.nix"), "w") as f:
+  f.write(txt)
