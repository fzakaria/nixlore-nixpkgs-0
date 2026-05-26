From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_ocamlPackages.uring:_2.7.0_=E2=86=92_2.14.0?=
Date: Tue, 26 May 2026 14:22:39 +0000
Message-ID: <524459.patch.5ae00f6dc7c8@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459/commits/5ae00f6dc7c803d607e5da5e554e572a7fae0865
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/uring/default.nix           | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 6ee432359967..8619c6ca7e44 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
   ocaml,
-  version ? if lib.versionAtLeast ocaml.version "5.1" then "2.7.0" else "0.9",
+  version ? if lib.versionAtLeast ocaml.version "5.1" then "2.14.0" else "0.9",
+  fetchurl,
   buildDunePackage,
   cstruct,
+  pkg-config,
   dune-configurator,
-  fetchurl,
   fmt,
   optint,
   mdx,
@@ -18,9 +19,9 @@ let
         minimalOCamlVersion = "4.12";
         hash = "sha256-eXWIxfL9UsKKf4sanBjKfr6Od4fPDctVnkU+wjIXW0M=";
       };
-      "2.7.0" = {
+      "2.14.0" = {
         minimalOCamlVersion = "5.1.0";
-        hash = "sha256-mePi6/TXtxgtLYLyHRAdnRcgeldCVgUaPY+MZXSzC6U=";
+        hash = "sha256-U6B3/ExryC7WLYj1iIUHoXZQluFE56Rf3dwOpux/qIE=";
       };
     }
     .${version};
@@ -35,16 +36,20 @@ buildDunePackage rec {
     inherit (param) hash;
   };
 
-  propagatedBuildInputs = [
-    cstruct
-    fmt
-    optint
+  nativeBuildInputs = [
+    pkg-config
   ];
 
   buildInputs = [
     dune-configurator
   ];
 
+  propagatedBuildInputs = [
+    cstruct
+    fmt
+    optint
+  ];
+
   checkInputs = [
     mdx
   ];
