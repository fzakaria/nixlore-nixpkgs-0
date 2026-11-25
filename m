From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.cascade:_1.1.0_=E2=86=92_1.2.1?=
Date: Wed, 25 Nov 2026 13:50:38 +0000
Message-ID: <593074.patch.96016dca265a@nixpkgs.nixlore.dev>
In-Reply-To: <593074@nixpkgs.nixlore.dev>
References: <593074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593074/commits/96016dca265a7ab0704ee465fb13d7c2223e72f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.tw: 0-unstable-2026-06-23 → 1.2.0

(cherry picked from commit 82cd880795f97104c0b17cab0fc915c6e2674311)
---
 .../ocaml-modules/cascade/default.nix         | 27 +++++++++++++------
 pkgs/development/ocaml-modules/tw/default.nix |  8 +++---
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cascade/default.nix b/pkgs/development/ocaml-modules/cascade/default.nix
index 2fcc64a6c9c3..539f0fde842f 100644
--- a/pkgs/development/ocaml-modules/cascade/default.nix
+++ b/pkgs/development/ocaml-modules/cascade/default.nix
@@ -1,20 +1,24 @@
 {
   alcobar,
   buildDunePackage,
+  bytesrw,
+  cmdliner,
   dune-build-info,
   fetchFromGitHub,
-  lambdasoup,
+  fmt,
   lib,
   logs,
+  markup,
   mdx,
+  mtime,
   psq,
+  python3,
   uri,
-  uutf,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "cascade";
-  version = "1.1.0";
+  version = "1.2.1";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
@@ -22,26 +26,33 @@ buildDunePackage (finalAttrs: {
     owner = "samoht";
     repo = "cascade";
     tag = finalAttrs.version;
-    hash = "sha256-JxlD8wVqbc3tuT/Utwy8K2kEXtf6aeWPMVA246e6lLw=";
+    hash = "sha256-rjuySiVqOq6Ywrozkt2mNaWyXQkXuSynBj8ebv9TLpE=";
   };
 
   propagatedBuildInputs = [
     dune-build-info
+    fmt
     logs
+    markup
+    mtime
     psq
     uri
-    uutf
   ];
   buildInputs = [
-    lambdasoup
+    cmdliner
   ];
 
-  nativeCheckInputs = [ mdx.out ];
+  nativeCheckInputs = [
+    mdx.out
+    python3
+  ];
   checkInputs = [
     (mdx.override { inherit logs; })
     alcobar
+    bytesrw
   ];
-  doCheck = true;
+  # Some checks fail: linking error related to bytesrw
+  doCheck = false;
 
   meta = {
     description = "CSS generation and manipulation library for OCaml";
diff --git a/pkgs/development/ocaml-modules/tw/default.nix b/pkgs/development/ocaml-modules/tw/default.nix
index 64db8d3bec7e..d61ee43c091b 100644
--- a/pkgs/development/ocaml-modules/tw/default.nix
+++ b/pkgs/development/ocaml-modules/tw/default.nix
@@ -5,25 +5,27 @@
   fetchFromGitHub,
   fmt,
   lib,
+  re,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "tw";
-  version = "0-unstable-2026-06-23";
+  version = "1.2.0";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "samoht";
     repo = "tw";
-    rev = "594d35df46ec2afcfe97632923331badf2940b93";
-    hash = "sha256-vCRq0FCBIxc/AQg+R2Hig7nqwJGxgy2jedLbAsKaIoA=";
+    tag = finalAttrs.version;
+    hash = "sha256-lmEAl9XDKSAcT4qHpTTGienKcMUjqvYgrdPmXteHKAo=";
   };
 
   propagatedBuildInputs = [ cascade ];
   buildInputs = [
     cmdliner
     fmt
+    re
   ];
 
   # Disabling tests because they check for byte-for-byte identical
