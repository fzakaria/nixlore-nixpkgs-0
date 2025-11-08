From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] inkscape: add man output
Date: Sat, 08 Nov 2025 22:27:43 +0000
Message-ID: <459885.patch.3f11be809b87@nixpkgs.nixlore.dev>
In-Reply-To: <459885@nixpkgs.nixlore.dev>
References: <459885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459885/commits/3f11be809b87897b3a8f7e08df6298cebe30d16a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix         | 4 ++++
 pkgs/applications/graphics/inkscape/with-extensions.nix | 7 +++++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 4220b8d1de2f..329353210fe5 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -75,6 +75,10 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "inkscape";
   version = "1.4.2";
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchurl {
     url = "https://inkscape.org/release/inkscape-${finalAttrs.version}/source/archive/xz/dl/inkscape-${finalAttrs.version}.tar.xz";
diff --git a/pkgs/applications/graphics/inkscape/with-extensions.nix b/pkgs/applications/graphics/inkscape/with-extensions.nix
index 7970cdfb89a4..e7ba0b10e8ac 100644
--- a/pkgs/applications/graphics/inkscape/with-extensions.nix
+++ b/pkgs/applications/graphics/inkscape/with-extensions.nix
@@ -17,6 +17,11 @@ in
 symlinkJoin {
   name = "inkscape-with-extensions-${lib.getVersion inkscape}";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   paths = [ inkscape ] ++ selectedExtensions;
 
   nativeBuildInputs = [ makeWrapper ];
@@ -24,6 +29,8 @@ symlinkJoin {
   postBuild = ''
     rm -f $out/bin/inkscape
     makeWrapper "${inkscape}/bin/inkscape" "$out/bin/inkscape" --set INKSCAPE_DATADIR "$out/share"
+
+    ln -s ${inkscape.man} $man
   '';
 
   inherit (inkscape) meta;
