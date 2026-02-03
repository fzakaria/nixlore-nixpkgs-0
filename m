From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitstatus: Add updateScript and drop with lib.maintainers
Date: Tue, 03 Feb 2026 17:31:03 +0000
Message-ID: <486618.patch.35701b4a8d89@nixpkgs.nixlore.dev>
In-Reply-To: <486618@nixpkgs.nixlore.dev>
References: <486618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486618/commits/35701b4a8d89faa0b0b8d7bf446cb4fb056b230a
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitstatus/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
index 4e741d33a5ef..c38c8aae4bfb 100644
--- a/pkgs/by-name/gi/gitstatus/package.nix
+++ b/pkgs/by-name/gi/gitstatus/package.nix
@@ -7,6 +7,7 @@
   zsh,
   zlib,
   runtimeShell,
+  nix-update-script,
 }:
 let
   romkatv_libgit2 = callPackage ./romkatv_libgit2.nix { };
@@ -120,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit romkatv_libgit2;
+    updateScript = nix-update-script { };
   };
 
   meta = {
@@ -133,9 +135,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/romkatv/gitstatus";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      mmlb
-      SuperSandro2000
+    maintainers = [
+      lib.maintainers.mmlb
+      lib.maintainers.SuperSandro2000
     ];
     platforms = lib.platforms.all;
     mainProgram = "gitstatusd";
