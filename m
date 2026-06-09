From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] gimp: enable strictDeps and structuredAttrs
Date: Tue, 09 Jun 2026 00:31:02 +0000
Message-ID: <529715.patch.1cec29620fbe@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/1cec29620fbe0d0066db4535c2dbe1fe855e3890
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index b6b50a672214..89a8c9f1cbd8 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -129,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt # for xsltproc
     gobject-introspection
     perl
+    python
     vala
 
     # for docs
@@ -222,6 +223,8 @@ stdenv.mkDerivation (finalAttrs: {
     gexiv2
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dbug-report-url=https://github.com/NixOS/nixpkgs/issues/new"
     "-Dicc-directory=/run/current-system/sw/share/color/icc"
@@ -335,6 +338,8 @@ stdenv.mkDerivation (finalAttrs: {
     gtk = gtk3;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GNU Image Manipulation Program";
     homepage = "https://www.gimp.org/";
