From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glfw: 3.4 -> 3.5.1
Date: Thu, 27 Aug 2026 12:25:11 +0000
Message-ID: <557033.patch.8fb0dec593c9@nixpkgs.nixlore.dev>
In-Reply-To: <557033@nixpkgs.nixlore.dev>
References: <557033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557033/commits/8fb0dec593c90ea4e973a99cf0731d59a4361af6
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glfw3/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 711406030b70..99bd58c37534 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -22,7 +22,7 @@
   withMinecraftPatch ? false,
 }:
 let
-  version = "3.4";
+  version = "3.5.1";
   minecraftPatches = fetchFromGitHub {
     owner = "BoyOrigin";
     repo = "glfw-wayland";
@@ -30,7 +30,7 @@ let
     hash = "sha256-kvWP34rOD4HSTvnKb33nvVquTGZoqP8/l+8XQ0h3b7Y=";
   };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "glfw${lib.optionalString withMinecraftPatch "-minecraft"}";
   inherit version;
 
@@ -42,8 +42,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "glfw";
     repo = "GLFW";
-    rev = version;
-    hash = "sha256-FcnQPDeNHgov1Z07gjFze0VMz2diOrpbKZCsI96ngz0=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-Vwi7MbzrQmcsENez987/Ju7H0pz0tSV6YC0DqwGeQ+w=";
   };
 
   # Fix linkage issues on X11 (https://github.com/NixOS/nixpkgs/issues/142583)
@@ -110,7 +110,8 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       Scrumplex
       twey
+      lukas-sgx
     ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
-}
+})
