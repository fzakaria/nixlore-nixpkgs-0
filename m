From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: symlink symbols and footprint libraries into kicad-base so that kicad 10 can discover it
Date: Fri, 08 May 2026 11:08:33 +0000
Message-ID: <518028.patch.3cdc2816256d@nixpkgs.nixlore.dev>
In-Reply-To: <518028@nixpkgs.nixlore.dev>
References: <518028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518028/commits/3cdc2816256d57b19a5cfb13217e187d26b00683
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/base.nix    | 9 +++++++++
 pkgs/by-name/ki/kicad/package.nix | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index 55976ff0e8c9..c43b90c1face 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -62,6 +62,7 @@
   debug,
   sanitizeAddress,
   sanitizeThreads,
+  templateDir ? null,
 }:
 
 assert lib.assertMsg (
@@ -207,6 +208,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontStrip = debug;
 
+  # KiCad looks for the stock library tables at
+  # KICAD_LIBRARY_DATA/template/{sym,fp}-lib-table, where KICAD_LIBRARY_DATA is
+  # compiled in as $out/share/kicad. Those files live in separate library packages.
+  postInstall = optionalString (templateDir != null) ''
+    rm -rf $out/share/kicad/template
+    ln -s ${templateDir} $out/share/kicad/template
+  '';
+
   meta = {
     description = "Just the built source without the libraries";
     longDescription = ''
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 17375461d17d..9fc7856da47f 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -186,6 +186,7 @@ stdenv.mkDerivation rec {
     inherit wxGTK python wxPython;
     inherit withNgspice withScripting withI18n;
     inherit debug sanitizeAddress sanitizeThreads;
+    templateDir = template_dir;
   };
 
   inherit pname;
