From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ber_metaocaml: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:41:39 +0000
Message-ID: <600708.patch.4480fe897dc5@nixpkgs.nixlore.dev>
In-Reply-To: <600708@nixpkgs.nixlore.dev>
References: <600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600708/commits/4480fe897dc50478e7c7f093df48946dd1415b32
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/ber_metaocaml/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/ber_metaocaml/package.nix b/pkgs/by-name/be/ber_metaocaml/package.nix
index 38df7bddbacd..f445474ee69f 100644
--- a/pkgs/by-name/be/ber_metaocaml/package.nix
+++ b/pkgs/by-name/be/ber_metaocaml/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   ncurses,
   libx11,
   xorgproto,
@@ -46,7 +47,13 @@ stdenv.mkDerivation rec {
   configureFlags = optionals useX11 [ "--enable-flambda" ];
 
   dontStrip = true;
-  buildInputs = [ ncurses ] ++ optionals useX11 x11deps;
+  strictDeps = true;
+  __structuredAttrs = true;
+  buildInputs = [
+    bashNonInteractive # Shebang of metaocamlmktop
+    ncurses
+  ]
+  ++ optionals useX11 x11deps;
 
   postConfigure = ''
     tar -xvzf $metaocaml
