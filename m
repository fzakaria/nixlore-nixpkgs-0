From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] obs-transition-table: 0.2.7-unstable-2024-11-27 -> 0.3.1
Date: Sun, 06 Dec 2026 14:32:34 +0000
Message-ID: <598327.patch.9229bffaf854@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327/commits/9229bffaf854d6f667e24f68c32b447b6e589eb7
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-transition-table/package.nix      | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
index d896d54811ff..86f6f789a754 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   obs-studio,
   qt6,
@@ -10,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-transition-table";
-  version = "0.2.7-unstable-2024-11-27";
+  version = "0.3.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,10 +19,18 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-transition-table";
-    rev = "976fe236dac7082b6c953f950fcb9e50495ce624";
-    hash = "sha256-TPRqKjEXdvjv+RfHTaeeO4GHur2j/+onehcu0I/HdD0=";
+    tag = finalAttrs.version;
+    hash = "sha256-xN74lvvnOUmOZR2BSfHfGOzhOTbUDdzbz5RKNgtLGx0=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "qt-6.10-guiprivate.patch";
+      url = "https://github.com/exeldro/obs-transition-table/commit/eb06df8e24ce9939cd9644ba2c3932d42cb42573.patch?full_index=1";
+      hash = "sha256-ssWqKWB/p40ihNjWi3/pgspUSpFx9iQngSWyWEXLaA4=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
