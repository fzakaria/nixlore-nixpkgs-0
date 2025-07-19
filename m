From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomb: 2.11 -> 2.12
Date: Sat, 19 Jul 2025 08:00:48 +0000
Message-ID: <426598.patch.de66f132dd43@nixpkgs.nixlore.dev>
In-Reply-To: <426598@nixpkgs.nixlore.dev>
References: <426598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426598/commits/de66f132dd43abe39991a334721d52381d549c08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dyne/tomb/compare/v2.11...v2.12
---
 pkgs/by-name/to/tomb/package.nix | 57 ++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
index aed30e3d4524..f240d3911818 100644
--- a/pkgs/by-name/to/tomb/package.nix
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -1,4 +1,5 @@
 {
+  acl,
   coreutils,
   cryptsetup,
   e2fsprogs,
@@ -16,19 +17,39 @@
   nix-update-script,
   pinentry,
   stdenvNoCC,
+  testers,
   util-linux,
   zsh,
 }:
 
-stdenvNoCC.mkDerivation rec {
+let
+  runtimeDependencies = [
+    acl # setfacl
+    coreutils # shred
+    cryptsetup
+    e2fsprogs # resize2fs
+    file
+    gawk
+    getent
+    gettext
+    gnugrep
+    gnupg
+    libargon2
+    lsof
+    pinentry
+    util-linux
+  ];
+
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tomb";
-  version = "2.11";
+  version = "2.12";
 
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "Tomb";
-    tag = "v${version}";
-    hash = "sha256-H9etbodTKxROJAITbViQQ6tkEr9rKNITTHfsGGQbyR0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P8YS6PlfrAHY2EsSyCG8QAeDbN7ChHmjxtqIAtMLomk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -49,33 +70,21 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
 
     wrapProgram $out/bin/tomb \
-      --prefix PATH : $out/bin:${
-        lib.makeBinPath [
-          coreutils
-          cryptsetup
-          e2fsprogs
-          file
-          gawk
-          getent
-          gettext
-          gnugrep
-          gnupg
-          libargon2
-          lsof
-          pinentry
-          util-linux
-        ]
-      }
+      --prefix PATH : $out/bin:${lib.makeBinPath runtimeDependencies}
   '';
 
   passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "tomb -v";
+    };
     updateScript = nix-update-script { };
   };
 
   meta = {
     description = "File encryption on GNU/Linux";
-    homepage = "https://www.dyne.org/software/tomb/";
-    changelog = "https://github.com/dyne/Tomb/blob/v${version}/ChangeLog.md";
+    homepage = "https://dyne.org/tomb/";
+    changelog = "https://github.com/dyne/Tomb/blob/v${finalAttrs.version}/ChangeLog.md";
     license = lib.licenses.gpl3Only;
     mainProgram = "tomb";
     maintainers = with lib.maintainers; [
@@ -84,4 +93,4 @@ stdenvNoCC.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})
