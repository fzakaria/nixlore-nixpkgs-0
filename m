From: "William Weiskopf" <william@weiskopf.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbz: wrap pactl and pw-metadata into PATH
Date: Sun, 24 May 2026 14:25:38 +0000
Message-ID: <523630.patch.0d1aeb93c033@nixpkgs.nixlore.dev>
In-Reply-To: <523630@nixpkgs.nixlore.dev>
References: <523630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523630/commits/0d1aeb93c033e8e679f866eda8682042780bec9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbz uses pactl for PipeWire device enumeration and sink routing, and
pw-metadata for bit-perfect sample rate queries. Without these on PATH,
audio playback fails with "Failed to run pactl: No such file or directory".

(cherry picked from commit feafc3f8466f71ffa37e39b7f6aaa5f89dfb4956)
---
 pkgs/by-name/qb/qbz/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
index 48be10207e6d..c85cb111c22c 100644
--- a/pkgs/by-name/qb/qbz/package.nix
+++ b/pkgs/by-name/qb/qbz/package.nix
@@ -14,7 +14,9 @@
   nodejs,
   npmHooks,
   openssl,
+  pipewire, # pw-metadata for bit-perfect sample rate queries
   pkg-config,
+  pulseaudio, # pactl for PipeWire device enumeration and sink routing
   rustPlatform,
   webkitgtk_4_1,
   wrapGAppsHook3,
@@ -66,6 +68,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     gappsWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pulseaudio
+          pipewire
+        ]
+      }
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           libappindicator
