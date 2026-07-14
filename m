From: "linus" <linus.f@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: fix GLib-GIO-ERROR
Date: Tue, 14 Jul 2026 17:54:05 +0000
Message-ID: <541893.patch.66eabba1dcc9@nixpkgs.nixlore.dev>
In-Reply-To: <541893@nixpkgs.nixlore.dev>
References: <541893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541893/commits/66eabba1dcc9d01b27a27bdf9076bbace30f8584
X-GitHub-Login: linusfri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 179f7ec5d6f8..c9eab8342184 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -10,13 +10,13 @@
   cubeb,
   enet,
   fetchFromGitea,
-  fetchpatch,
   fetchurl,
   ffmpeg-headless,
   fmt,
   frozen-containers,
   gamemode,
   glslang,
+  gtk3,
   httplib,
   kdePackages,
   libopus,
@@ -42,6 +42,7 @@
   zlib,
   zstd,
   writeScript,
+  wrapGAppsHook3,
   callPackage,
 }:
 
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     qt6.qttools
     qt6.wrapQtAppsHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -165,6 +167,10 @@ stdenv.mkDerivation (finalAttrs: {
         pipewire
       ]
     })
+
+    gappsWrapperArgs+=(
+        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+      )
   '';
 
   passthru = {
