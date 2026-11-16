From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.eio:_1.6_=E2=86=92_1.7?=
Date: Mon, 16 Nov 2026 18:28:58 +0000
Message-ID: <589117.patch.6a274435781e@nixpkgs.nixlore.dev>
In-Reply-To: <589117@nixpkgs.nixlore.dev>
References: <589117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589117/commits/6a274435781e1a07d7487aecd121eb5ffb9f1e30
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tho this require OCaml 5.4 now
---
 pkgs/development/ocaml-modules/eio/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
index 1a6f45ca61cc..62ad802716d0 100644
--- a/pkgs/development/ocaml-modules/eio/default.nix
+++ b/pkgs/development/ocaml-modules/eio/default.nix
@@ -2,7 +2,9 @@
   lib,
   ocaml,
   version ?
-    if lib.versionAtLeast ocaml.version "5.2" then
+    if lib.versionAtLeast ocaml.version "5.4" then
+      "1.7"
+    else if lib.versionAtLeast ocaml.version "5.2" then
       "1.6"
     else if lib.versionAtLeast ocaml.version "5.1" then
       "1.2"
@@ -40,6 +42,10 @@ let
         minimalOCamlVersion = "5.2";
         hash = "sha256-wfBJhrQBCUF2SUhj3eHKmykrWf3GeanXAj5VjYD7WxU=";
       };
+      "1.7" = {
+        minimalOCamlVersion = "5.4";
+        hash = "sha256-qXccDX9NnZ/he63T0UfJboXzRBCrJSEZreKkB6tBzLU=";
+      };
     }
     ."${version}";
 in
