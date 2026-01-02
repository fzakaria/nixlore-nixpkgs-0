From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmlive: 5.6.0-unstable-2025-06-21 -> 5.7.0-unstable-2026-01-02
Date: Fri, 02 Jan 2026 20:50:11 +0000
Message-ID: <476367.patch.c34314ba90ae@nixpkgs.nixlore.dev>
In-Reply-To: <476367@nixpkgs.nixlore.dev>
References: <476367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476367/commits/c34314ba90ae6ef214fca794dbaf32276f083c6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/THMonster/dmlive/compare/485eae06737530360c0e6f6415c62791767d595b...47b06e57fc0fa9cf888f7c054f776a73d65e77ce
(cherry picked from commit 01af1af2628ae57ea3889e2aec464bda2075fc1b)
---
 pkgs/by-name/dm/dmlive/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index 928260641c6e..a301ddd61701 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -7,8 +7,7 @@
   makeWrapper,
   openssl,
   mpv,
-  ffmpeg_6,
-  nodejs,
+  ffmpeg,
 }:
 
 let
@@ -20,16 +19,16 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "dmlive";
-  version = "5.6.0-unstable-2025-06-21";
+  version = "5.7.0-unstable-2026-01-02";
 
   src = fetchFromGitHub {
     owner = "THMonster";
     repo = "dmlive";
-    rev = "485eae06737530360c0e6f6415c62791767d595b"; # no tag
-    hash = "sha256-0JjPZPtAtbxdh0HDycWHEonZggBcoqv5SJUnhKzXNIk=";
+    rev = "47b06e57fc0fa9cf888f7c054f776a73d65e77ce"; # no tag
+    hash = "sha256-Q1QOJZ6VW65MG0wzJAgW9p4mF6a48qYRdDaeQyDTbk8=";
   };
 
-  cargoHash = "sha256-B1v9m4Nn5wXMbNBlh7+A8zBejJ0tHdqvSXVpRz+wC5g=";
+  cargoHash = "sha256-hRJ81Opxh3tHHZAVTXzQKTmv+psbeGW1KHyoRBfnnWI=";
 
   nativeBuildInputs = [
     pkg-config
@@ -44,8 +43,7 @@ rustPlatform.buildRustPackage {
     wrapProgram "$out/bin/dmlive" --suffix PATH : "${
       lib.makeBinPath [
         mpv
-        ffmpeg_6
-        nodejs
+        ffmpeg
       ]
     }"
     install -Dm644 ${desktop} $out/share/applications/dmlive-mime.desktop
@@ -58,6 +56,9 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/THMonster/dmlive";
     license = lib.licenses.mit;
     mainProgram = "dmlive";
-    maintainers = with lib.maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [
+      nickcao
+      rebmit
+    ];
   };
 }
