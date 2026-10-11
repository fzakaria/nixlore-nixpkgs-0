From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnum4: build offline html documentation
Date: Sun, 11 Oct 2026 13:12:07 +0000
Message-ID: <572806.patch.d1918f30424e@nixpkgs.nixlore.dev>
In-Reply-To: <572806@nixpkgs.nixlore.dev>
References: <572806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572806/commits/d1918f30424ec1c9346ad87cd6a3563b22a96b4d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since GNU m4 is a bootstrap package, the documentation is built in a
separate derivation instead of being new output of main derivation.
---
 pkgs/by-name/gn/gnum4/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
index 78e02d2698fa..899e5b9885fe 100644
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   gnulib,
+  texinfo,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -49,6 +50,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  # Separate derivation due bootstrapping and cyclic dependencies.
+  passthru.doc = stdenv.mkDerivation {
+    # Mimic look and feel of multiple outputs.
+    name = "${finalAttrs.pname}-${finalAttrs.version}-doc";
+    inherit (finalAttrs) src;
+    dontConfigure = true;
+
+    nativeBuildInputs = [ texinfo ];
+    buildPhase = ''
+      makeinfo --html --no-split doc/m4.texi
+    '';
+
+    installPhase = ''
+      install -Dm644 ./m4.html $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}/index.html
+    '';
+  };
+
   meta = {
     description = "GNU M4, a macro processor";
     longDescription = ''
