From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] makeFontsConf: enable strictDeps, enable structuredAttrs
Date: Mon, 16 Nov 2026 13:18:19 +0000
Message-ID: <589008.patch.6b2ec0598f06@nixpkgs.nixlore.dev>
In-Reply-To: <589008@nixpkgs.nixlore.dev>
References: <589008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589008/commits/6b2ec0598f06e9d4b86a0ffd9751aca020261c87
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/fontconfig/make-fonts-conf.nix          | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index 6717f0513924..2012006649d4 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -9,6 +9,7 @@
 
 let
   fontconfig_ = fontconfig;
+  toStringParam = lib.concatStringsSep " ";
 in
 {
   fontconfig ? fontconfig_,
@@ -44,9 +45,15 @@ runCommand "fonts.conf"
   {
     nativeBuildInputs = [ libxslt ];
     buildInputs = [ fontconfig ];
-    inherit fontDirectories includes;
+    strictDeps = true;
+    __structuredAttrs = true;
+    # These values are passed via --stringparam and must be space-separated strings (not arrays).
+    # They are split via 'str:tokenize()' inside the stylesheet so there is nothing to be gained by
+    # trying to keep more structure here (e.g. to allow whitespace in paths).
+    fontDirectories = toStringParam fontDirectories;
+    includes = toStringParam includes;
     # Add a default font for non-nixos systems, <1MB and in nixos defaults.
-    impureFontDirectories = impureFontDirectories ++ [ dejavu_fonts.minimal ];
+    impureFontDirectories = toStringParam (impureFontDirectories ++ [ dejavu_fonts.minimal ]);
   }
   ''
     xsltproc --stringparam fontDirectories "$fontDirectories" \
