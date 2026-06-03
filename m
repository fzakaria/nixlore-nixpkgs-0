From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] transito: use installIconsHook
Date: Wed, 03 Jun 2026 21:54:06 +0000
Message-ID: <527753.patch.c918444af570@nixpkgs.nixlore.dev>
In-Reply-To: <527753@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753/commits/c918444af5701c1dacc8d04a3a903b7aa055c79c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transito/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index 7e60406bfc9c..366112a6f6d5 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromSourcehut,
+  installIconsHook,
   pkg-config,
   vulkan-headers,
   libxkbcommon,
@@ -27,7 +28,13 @@ buildGoModule (finalAttrs: {
   };
   vendorHash = "sha256-mgvfrNKvdjLa7O0oTSec8u3eHHU66ZDqpKzNeeyy2J0=";
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    installIconsHook
+    pkg-config
+  ];
   buildInputs = [
     vulkan-headers
     libxkbcommon
@@ -41,14 +48,13 @@ buildGoModule (finalAttrs: {
   ];
 
   tags = [ "sqlite_math_functions" ];
-  ldflags = [ "-X git.sr.ht/~mil/transito/src/uipages/pageconfig.Commit=${finalAttrs.version}" ];
+  ldflags = [
+    "-X"
+    "git.sr.ht/~mil/transito/src/uipages/pageconfig.Commit=${finalAttrs.version}"
+  ];
 
   postInstall = ''
     install -Dm644 -t $out/share/applications assets/transito.desktop
-    for icon in assets/transito_*.png; do
-      name=$(basename $icon .png)
-      install -Dm644 $icon $out/share/icons/hicolor/''${name#transito_}/apps/transito.png
-    done
   '';
 
   doCheck = false; # no test
