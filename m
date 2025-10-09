From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: mark broken on riscv
Date: Thu, 09 Oct 2025 16:25:11 +0000
Message-ID: <450355.patch.602d6497b16f@nixpkgs.nixlore.dev>
In-Reply-To: <450355@nixpkgs.nixlore.dev>
References: <450355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450355/commits/602d6497b16f5a5e62e615cb811798898ef9e2f2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxGTK31/package.nix              | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix              | 4 ++--
 pkgs/development/libraries/webkitgtk/default.nix | 3 ++-
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index e474550d6223..cdac50a255fe 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -20,7 +20,7 @@
   withPrivateFonts ? false,
   withEGL ? true,
   withMesa ? !stdenv.hostPlatform.isDarwin,
-  withWebKit ? stdenv.hostPlatform.isDarwin,
+  withWebKit ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1,
   webkitgtk_4_1,
   libpng,
 }:
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional withCurl curl
   ++ lib.optional withMesa libGLU
-  ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_1
+  ++ lib.optional withWebKit webkitgtk_4_1
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libpng
   ];
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 80a179152dfb..0da6869e9d51 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -27,7 +27,7 @@
   compat30 ? true,
   unicode ? true,
   withMesa ? !stdenv.hostPlatform.isDarwin,
-  withWebKit ? true,
+  withWebKit ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1,
   webkitgtk_4_1,
 }:
 let
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     xorgproto
   ]
   ++ lib.optional withMesa libGLU
-  ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_1
+  ++ lib.optional withWebKit webkitgtk_4_1
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     expat
   ];
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 484b42af0acd..ec7128d48287 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -76,6 +76,7 @@
   withLibsecret ? true,
   systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemd,
   testers,
+  stdenv,
 }:
 
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
@@ -263,6 +264,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     ];
     platforms = platforms.linux ++ platforms.darwin;
     teams = [ teams.gnome ];
-    broken = clangStdenv.hostPlatform.isDarwin;
+    broken = clangStdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isRiscV64;
   };
 })
