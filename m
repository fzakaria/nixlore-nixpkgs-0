From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.vdom:_0.3_=E2=86=92_0.4?=
Date: Tue, 27 Oct 2026 08:28:18 +0000
Message-ID: <579581.patch.063c9bac5a9c@nixpkgs.nixlore.dev>
In-Reply-To: <579581@nixpkgs.nixlore.dev>
References: <579581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579581/commits/063c9bac5a9c85afa76293493ca3c7f57315f734
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/vdom/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/vdom/default.nix b/pkgs/development/ocaml-modules/vdom/default.nix
index 918e086397e0..f2540d2d7708 100644
--- a/pkgs/development/ocaml-modules/vdom/default.nix
+++ b/pkgs/development/ocaml-modules/vdom/default.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  fetchzip,
+  fetchurl,
   buildDunePackage,
   js_of_ocaml-compiler,
   gen_js_api,
   ojs,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "vdom";
-  version = "0.3";
-  minimalOCamlVersion = "4.08";
+  version = "0.4";
+  minimalOCamlVersion = "4.13";
 
-  src = fetchzip {
-    url = "https://github.com/LexiFi/ocaml-vdom/archive/refs/tags/${version}.tar.gz";
-    hash = "sha256-mlXOb+KCdHWNL9PAppan7m7JaP83JEjq+tu14JI+NJo=";
+  src = fetchurl {
+    url = "https://github.com/LexiFi/ocaml-vdom/releases/download/${finalAttrs.version}/vdom-${finalAttrs.version}.tbz";
+    hash = "sha256-MyFghu7u7WBcRYDIPnYVzHu1QBJmsCWgFPpHAiDREc0=";
   };
 
   nativeBuildInputs = [
@@ -36,4 +36,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jayesh-bhoot ];
   };
-}
+})
