From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haxe_4_1: drop
Date: Wed, 06 May 2026 20:19:19 +0000
Message-ID: <517426.patch.4be745c94828@nixpkgs.nixlore.dev>
In-Reply-To: <517426@nixpkgs.nixlore.dev>
References: <517426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517426/commits/4be745c94828fca8788b11230e927f027646a498
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL since 2021 and uses EOL version of mbedtls
---
 pkgs/development/compilers/haxe/default.nix | 48 ++++++---------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 14 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index 75a90e4d6be7..f7a7bafc31e8 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -6,41 +6,23 @@
   ocaml-ng,
   dune,
   zlib,
-  pcre,
   pcre2,
   neko,
-  mbedtls_2,
   mbedtls,
 }:
 let
   ocamlDependencies =
-    version:
-    if lib.versionAtLeast version "4.3" then
-      with ocaml-ng.ocamlPackages;
-      [
-        ocaml
-        findlib
-        sedlex
-        xml-light
-        ptmap
-        camlp5
-        sha
-        luv
-        extlib
-      ]
-    else
-      with ocaml-ng.ocamlPackages_4_10;
-      [
-        ocaml
-        findlib
-        sedlex
-        xml-light
-        ptmap
-        camlp5
-        sha
-        luv-0-5-12
-        extlib-1-7-7
-      ];
+    version: with ocaml-ng.ocamlPackages; [
+      ocaml
+      findlib
+      sedlex
+      xml-light
+      ptmap
+      camlp5
+      sha
+      luv
+      extlib
+    ];
 
   generic =
     {
@@ -55,9 +37,9 @@ let
         zlib
         neko
         dune
+        pcre2
+        mbedtls
       ]
-      ++ (if lib.versionAtLeast version "4.3" then [ pcre2 ] else [ pcre ])
-      ++ (if lib.versionAtLeast version "4.3" then [ mbedtls ] else [ mbedtls_2 ])
       ++ ocamlDependencies version;
 
       src = fetchFromGitHub {
@@ -148,10 +130,6 @@ let
     };
 in
 {
-  haxe_4_1 = generic {
-    version = "4.1.5";
-    hash = "sha256-QP5/jwexQXai1A5Iiwiyrm+/vkdAc+9NVGt+jEQz2mY=";
-  };
   haxe_4_3 = generic {
     version = "4.3.7";
     hash = "sha256-sQb7MCoH2dZOvNmDQ9P0yFYrSXYOMn4FS/jlyjth39Y=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f2254d378f12..9228adf94dc4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -928,6 +928,7 @@ mapAliases {
   hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
   haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
+  haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
   helvum = throw "'helvum' has been removed as it was unmaintained upstream and relied on a vulnerable dependency. Consider using 'crosspipe' instead."; # Added 2026-03-04
   HentaiAtHome = throw "'HentaiAtHome' has been renamed to/replaced by 'hentai-at-home'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85552cdaef1c..c2dc69324293 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4145,7 +4145,6 @@ with pkgs;
     (callPackage ../development/compilers/haxe {
     })
     haxe_4_3
-    haxe_4_1
     ;
 
   haxe = haxe_4_3;
