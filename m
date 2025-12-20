From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gnum4: build offline html documentation
Date: Sat, 20 Dec 2025 18:44:17 +0000
Message-ID: <472785.patch.753fbd56f0f4@nixpkgs.nixlore.dev>
In-Reply-To: <472785@nixpkgs.nixlore.dev>
References: <472785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472785/commits/753fbd56f0f464acff36dfed52341945875570be
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since GNU m4 is a bootstrap package, the documentation is built in
separate derivation instead of being new output of main derivation.
---
 pkgs/by-name/gn/gnum4/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
index 7f11614842a2..6cf946fc6dc3 100644
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  gnum4,
+  texinfo,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -69,4 +71,23 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 
+  passthru = {
+    # Separate derivation due bootstrapping and cyclic dependencies.
+    doc = stdenv.mkDerivation {
+      # Mimic look and feel of multiple outputs.
+      name = "${gnum4.name}-doc";
+      inherit (gnum4) src;
+      dontConfigure = true;
+
+      nativeBuildInputs = [ texinfo ];
+      buildPhase = ''
+        makeinfo --html --no-split doc/m4.texi
+      '';
+
+      installPhase = ''
+        mkdir -p $out/share/doc/${gnum4.name}
+        cp ./m4.html $out/share/doc/${gnum4.name}/index.html
+      '';
+    };
+  };
 })
