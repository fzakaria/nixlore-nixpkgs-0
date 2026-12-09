From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] replace: set and comply with license terms
Date: Wed, 09 Dec 2026 20:18:40 +0000
Message-ID: <600007.patch.0c76837487cd@nixpkgs.nixlore.dev>
In-Reply-To: <600007@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007/commits/0c76837487cdd5250730bbcc1dbd9262e9c0f217
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source code explicitly states it is "freely modifiable and
re-distributable, providing the original unmodified text of the README
is supplied with any re-distribution."  So copy the unmodified text of
the README into the distribution, and record the package as having a
free license.
---
 pkgs/by-name/re/replace/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index 4c7aa605294c..b6a02ce0facc 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -29,7 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preInstall = "mkdir -p $out/share/man";
-  postInstall = "mv $out/bin/replace $out/bin/replace-literal";
+  postInstall = ''
+    mv $out/bin/replace $out/bin/replace-literal
+
+    # Required for license compliance
+    mkdir -p $out/share/doc/replace
+    cp README $out/share/doc/replace/README
+  '';
 
   patches = [ ./malloc.patch ];
 
@@ -39,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "replace-literal";
     maintainers = [ lib.maintainers.me-and ];
     platforms = lib.platforms.unix;
-    license = lib.licenses.unfree;
+    # From HPUX.Install in the source package:
+    #
+    #     This software is freely modifiable and re-distributable, providing
+    #     the original unmodified text of the README is supplied with any
+    #     re-distribution.
+    license = lib.licenses.free;
   };
 })
