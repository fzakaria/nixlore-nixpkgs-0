From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patchutils: patch bash shebangs
Date: Wed, 26 Aug 2026 19:56:28 +0000
Message-ID: <556821.patch.692a41b69e1c@nixpkgs.nixlore.dev>
In-Reply-To: <556821@nixpkgs.nixlore.dev>
References: <556821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556821/commits/692a41b69e1cf7a8ba1937235c6636b8937bcf24
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make sure that all executables get wrapped properly.

Fixes #556799
---
 pkgs/tools/text/patchutils/generic.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index c42cc5be4d63..d3577d4ce8da 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   perl,
+  bashNonInteractive,
   makeWrapper,
   version,
   sha256,
@@ -20,7 +21,11 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl ] ++ extraBuildInputs;
+  buildInputs = [
+    perl
+    bashNonInteractive
+  ]
+  ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
 
   preConfigure = ''
@@ -28,9 +33,11 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    for bin in $out/bin/{splitdiff,rediff,editdiff,dehtmldiff}; do
-      wrapProgram "$bin" \
-        --prefix PATH : "$out/bin"
+    for bin in $out/bin/*; do
+      if [[ ! -h "$bin" ]]; then
+        wrapProgram "$bin" \
+          --prefix PATH : "$out/bin"
+      fi
     done
   '';
 
