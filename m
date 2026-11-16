From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gams: add postInstall hook, move assertion to top-level of derivation
Date: Mon, 16 Nov 2026 22:13:11 +0000
Message-ID: <589202.patch.eafa24cd4364@nixpkgs.nixlore.dev>
In-Reply-To: <589202@nixpkgs.nixlore.dev>
References: <589202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589202/commits/eafa24cd43645db99221d85943a259afce1cfc34
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jack rosenberg <56937175+jackrosenberg@users.noreply.github.com>
---
 pkgs/by-name/ga/gams/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
index 01385fdc5d7f..640fe480e871 100644
--- a/pkgs/by-name/ga/gams/package.nix
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -24,18 +24,21 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ file ];
   dontBuild = true;
 
-  installPhase =
-    assert licenseFile != null;
-    ''
-      mkdir -p "$out/bin" "$out/share/gams"
-      cp -a * "$out/share/gams"
-
-      cp ${licenseFile} $out/share/gams/gamslice.txt
-    ''
-    + lib.optionalString (optgamsFile != null) ''
-      cp ${optgamsFile} $out/share/gams/optgams.def
-      ln -s $out/share/gams/optgams.def $out/bin/optgams.def
-    '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin" "$out/share/gams"
+    cp -a * "$out/share/gams"
+  ''
+  + lib.optionalString (licenseFile != null) ''
+    cp ${licenseFile} $out/share/gams/gamslice.txt
+  ''
+  + lib.optionalString (optgamsFile != null) ''
+    cp ${optgamsFile} $out/share/gams/optgams.def
+    ln -s $out/share/gams/optgams.def $out/bin/optgams.def
+  ''
+  + ''
+    runHook postInstall
+  '';
 
   postFixup = ''
     for f in $out/share/gams/*; do
