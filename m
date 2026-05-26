From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/5]_ocamlPackages.uring:_2.14.0_=E2=86=92_2.15.0?=
Date: Tue, 26 May 2026 14:22:42 +0000
Message-ID: <524459.patch.56c236fc6f67@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459/commits/56c236fc6f67f63beb6e055c08460b2ed0080d4c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.15.x requires ocaml ≥ 5.2
---
 pkgs/development/ocaml-modules/uring/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index aa2ba6c55654..2085401e0f35 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -1,11 +1,17 @@
 {
   lib,
   ocaml,
-  version ? if lib.versionAtLeast ocaml.version "5.1" then "2.14.0" else "0.9",
+  version ?
+    if lib.versionAtLeast ocaml.version "5.2" then
+      "2.15.0"
+    else if lib.versionAtLeast ocaml.version "5.1" then
+      "2.14.0"
+    else
+      "0.9",
   fetchurl,
+  pkg-config,
   buildDunePackage,
   cstruct,
-  pkg-config,
   dune-configurator,
   fmt,
   optint,
@@ -23,6 +29,10 @@ let
         minimalOCamlVersion = "5.1.0";
         hash = "sha256-U6B3/ExryC7WLYj1iIUHoXZQluFE56Rf3dwOpux/qIE=";
       };
+      "2.15.0" = {
+        minimalOCamlVersion = "5.2.0";
+        hash = "sha256-MK1F5tTbvZT5MkyZrz28+nj4+Yo8VxdxCBDHghUdMYY=";
+      };
     }
     .${version};
 in
