From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syzkaller: use cross compilation in build
Date: Tue, 22 Jul 2025 16:17:59 +0000
Message-ID: <427494.patch.f08d5fcc179a@nixpkgs.nixlore.dev>
In-Reply-To: <427494@nixpkgs.nixlore.dev>
References: <427494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427494/commits/f08d5fcc179a8545391ff0daa5fc9809e7619bfa
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't change anything if targetSystem==hostSystem, but it
allows fuzzing e.g. a x86_64-linux guest on aarch64-darwin.
---
 pkgs/by-name/sy/syzkaller/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
index a2f1d4fdd272..278d68fd7b04 100644
--- a/pkgs/by-name/sy/syzkaller/package.nix
+++ b/pkgs/by-name/sy/syzkaller/package.nix
@@ -5,6 +5,17 @@
   go,
   ncurses,
 }:
+let
+  cpus = {
+    "x86_64" = "amd64";
+    "i686" = "386";
+    "aarch64" = "arm64";
+  };
+  targetSystem = lib.systems.parse.mkSystemFromString stdenv.targetPlatform.system;
+  targetOS = targetSystem.kernel.name;
+  targetArch = cpus.${targetSystem.cpu.name};
+  targetVMArch = cpus.${(lib.systems.parse.mkSystemFromString stdenv.hostPlatform.system).cpu.name};
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "syzkaller";
   version = "0-unstable-2024-01-09";
@@ -47,6 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postConfigure
   '';
 
+  makeFlags = [
+    "TARGETOS=${targetOS}"
+    "TARGETVMARCH=${targetVMArch}"
+    "TARGETARCH=${targetArch}"
+  ];
+
   dontInstall = true;
 
   meta = {
@@ -54,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/google/syzkaller";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.msanft ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "syz-manager";
   };
 })
