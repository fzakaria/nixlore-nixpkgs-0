From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webkitgtk_6_0: 2.54.0 -> 2.54.1
Date: Sat, 03 Oct 2026 12:16:15 +0000
Message-ID: <569779.patch.3b559ad6c99a@nixpkgs.nixlore.dev>
In-Reply-To: <569779@nixpkgs.nixlore.dev>
References: <569779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569779/commits/3b559ad6c99a4ca14106cd3ddc7def914faf86a6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/WebKit/WebKit/compare/webkitgtk-2.54.0...webkitgtk-2.54.1
(cherry picked from commit 03c321ac5653650b2d2c1f25fa510cd7802ff72d)
---
 pkgs/development/libraries/webkitgtk/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index a153a63a84ce..d24d51cc2277 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -85,7 +85,7 @@ in
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.54.0";
+  version = "2.54.1";
   name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
 
   outputs = [
@@ -100,7 +100,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hG/RnM7brh2/6QTybb8taKgAozpQyvKtUiLI3LPyVoI=";
+    hash = "sha256-6gu7AtvbxZaHSk5601tmZFs+CiMr0OQIHeXtkusKOX0=";
   };
 
   patches = lib.optionals clangStdenv.hostPlatform.isLinux [
@@ -117,15 +117,6 @@ clangStdenv.mkDerivation (finalAttrs: {
       hash = "sha256-MgaSpXq9l6KCLQdQyel6bQFHG53l3GY277WePpYXdjA=";
       name = "fix_ftbfs_riscv64.patch";
     })
-
-    # Fix https://bugs.webkit.org/show_bug.cgi?id=322394
-    # Upstream PR: https://github.com/WebKit/WebKit/pull/74512
-    # Fetching the patch vendored by gnome-build-meta because the upstream
-    # patch doesn't apply.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-build-meta/-/raw/7e4afe649fa1acbe9203004ad8fe1749c26e619d/patches/webkitgtk/main-thread.patch";
-      hash = "sha256-Dm6Yytt4mQy7qxSWiudGBqfQUVJRhNAc1n+o/NMR1cg=";
-    })
   ];
 
   nativeBuildInputs = [
