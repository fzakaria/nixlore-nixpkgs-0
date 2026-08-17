From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] shadps4-qtlauncher: 0-unstable-2026-06-07 -> 0-unstable-2026-08-08
Date: Mon, 17 Aug 2026 05:12:27 +0000
Message-ID: <553525.patch.b987a716281e@nixpkgs.nixlore.dev>
In-Reply-To: <553525@nixpkgs.nixlore.dev>
References: <553525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553525/commits/b987a716281e198db3693eb12535265226351269
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed0318621d83b0b5a5d43dc74bb1c32d90e33688)
---
 .../by-name/sh/shadps4-qtlauncher/package.nix | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index 943d5c60e7ea..751034e4b70b 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -10,26 +10,26 @@
   fmt,
   sdl3,
   toml11,
+  zarchive,
+  zstd,
 
   shadps4,
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-06-07";
+  version = "0-unstable-2026-08-08";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "eadffe744d6f2bb7b21aedeef2cc0f66cdffd6ed";
-    hash = "sha256-tlCP8Cu3UVoclaQ0cIVr89q7wwgkzFVwhMSqpVB6FnM=";
+    rev = "a12b988ef35d98f2222a614c05498b27fef87121";
+    hash = "sha256-ux9iXNV5QiBCyLCyDYTN1WtO+DyMlXrr+8xWX/4TmD4=";
 
     postCheckout = ''
-      cd "$out"
+      git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
+      date -u -d "@$(git -C "$out" log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
 
-      git rev-parse --short=8 HEAD > $out/COMMIT
-      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
-
-      git -C externals submodule update --init --recursive \
+      git -C "$out/externals" submodule update --init --recursive \
         volk \
         json \
         openal-soft \
@@ -64,6 +64,9 @@ clangStdenv.mkDerivation (finalAttrs: {
       --replace-fail "@shadps4-qt@" "$out"
   '';
 
+  # System Zstd is not linked by default
+  env.NIX_LDFLAGS = "-lzstd";
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -74,6 +77,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     fmt
     sdl3
     toml11
+    zarchive
+    zstd
     qt6.qtbase
     qt6.qttools
     qt6.qtmultimedia
