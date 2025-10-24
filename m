From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghostty: centralize maintainers
Date: Fri, 24 Oct 2025 07:04:45 +0000
Message-ID: <455142.patch.b2f0aa30d6f2@nixpkgs.nixlore.dev>
In-Reply-To: <455142@nixpkgs.nixlore.dev>
References: <455142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455142/commits/b2f0aa30d6f22b5445bb89d8a8df60e506f9eb8c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the merge, having `meta.maintainers` evaluate inconsistently
across platforms is kinda Weird

It also seems like this has been the case practically, with all updates
since `ghostty-bin` being added having been done together with `ghostty`
---
 pkgs/by-name/gh/ghostty/dmg.nix     | 1 -
 pkgs/by-name/gh/ghostty/package.nix | 6 ++++++
 pkgs/by-name/gh/ghostty/source.nix  | 5 -----
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/dmg.nix b/pkgs/by-name/gh/ghostty/dmg.nix
index d93c4ea0d8e2..0ac3aeb9669a 100644
--- a/pkgs/by-name/gh/ghostty/dmg.nix
+++ b/pkgs/by-name/gh/ghostty/dmg.nix
@@ -81,7 +81,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    maintainers = with lib.maintainers; [ Enzime ];
     outputsToInstall = [
       "out"
       "man"
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 47a5c9433968..9b81eaf07d36 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -42,6 +42,12 @@ package.overrideAttrs (
         builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
       }";
       license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        jcollie
+        pluiedev
+        getchoo
+        Enzime
+      ];
       mainProgram = "ghostty";
     } oldAttrs.meta or { };
   }
diff --git a/pkgs/by-name/gh/ghostty/source.nix b/pkgs/by-name/gh/ghostty/source.nix
index af987a66ca91..684179bf27df 100644
--- a/pkgs/by-name/gh/ghostty/source.nix
+++ b/pkgs/by-name/gh/ghostty/source.nix
@@ -155,11 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    maintainers = with lib.maintainers; [
-      jcollie
-      pluiedev
-      getchoo
-    ];
     outputsToInstall = [
       "out"
     ];
