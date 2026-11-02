From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] btrfs-assistant: 2.3.2 -> 3.0.0
Date: Mon, 02 Nov 2026 22:43:40 +0000
Message-ID: <582442.patch.2f665899386d@nixpkgs.nixlore.dev>
In-Reply-To: <582442@nixpkgs.nixlore.dev>
References: <582442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582442/commits/2f665899386d5aeebbcac684e8651a85eb2a4ac5
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrfs-assistant/package.nix | 28 ++++++++++++---------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-assistant/package.nix b/pkgs/by-name/bt/btrfs-assistant/package.nix
index 82306e4dff3a..137f2d6adcfc 100644
--- a/pkgs/by-name/bt/btrfs-assistant/package.nix
+++ b/pkgs/by-name/bt/btrfs-assistant/package.nix
@@ -5,6 +5,7 @@
   btrfs-progs,
   cmake,
   coreutils,
+  diffutils,
   git,
   pkg-config,
   qt6,
@@ -16,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btrfs-assistant";
-  version = "2.3.2";
+  version = "3.0.0";
 
   src = fetchFromGitLab {
     owner = "btrfs-assistant";
     repo = "btrfs-assistant";
     rev = finalAttrs.version;
-    hash = "sha256-dug56EbUp2Bn84MFSDN3+EWPm+e9CZm//BFNqLA65xE=";
+    hash = "sha256-FYSpsDLXmf2NBR97+M59ECmE3ClTlQCWm+mmxY8r/mw=";
   };
 
   nativeBuildInputs = [
@@ -44,20 +45,23 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableSnapper [ snapper ];
 
   postPatch = ''
-    substituteInPlace src/org.btrfs-assistant.pkexec.policy \
-      --replace-fail '/usr/bin' "$out/bin"
-
     substituteInPlace src/main.cpp \
       --replace-fail '/usr/share/btrfs-assistant/translations' "$out/share/btrfs-assistant/translations"
 
-    substituteInPlace src/btrfs-assistant \
-      --replace-fail 'btrfs-assistant-bin' "$out/bin/btrfs-assistant-bin"
-
-    substituteInPlace src/btrfs-assistant-launcher \
-      --replace-fail 'btrfs-assistant' "$out/bin/btrfs-assistant"
+    substituteInPlace src/helper/main.cpp \
+      --replace-fail '/usr/bin:/usr/sbin:/bin:/sbin' "${
+        lib.makeBinPath (
+          [
+            btrfs-progs
+            util-linux
+            diffutils
+          ]
+          ++ lib.optionals enableSnapper [ snapper ]
+        )
+      }"
   ''
   + lib.optionalString enableSnapper ''
-    substituteInPlace src/main.cpp \
+    substituteInPlace src/core/CoreService.cpp \
       --replace-fail '/usr/bin/snapper' "${lib.getExe snapper}"
 
     substituteInPlace src/btrfs-assistant.conf \
@@ -71,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/btrfs-assistant/btrfs-assistant";
     changelog = "https://gitlab.com/btrfs-assistant/btrfs-assistant/-/blob/${finalAttrs.version}/changelog";
     license = lib.licenses.gpl3Only;
-    mainProgram = "btrfs-assistant-bin";
+    mainProgram = "btrfs-assistant";
     maintainers = with lib.maintainers; [ khaneliman ];
     platforms = lib.platforms.linux;
   };
