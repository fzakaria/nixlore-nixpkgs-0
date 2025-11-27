From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.4.1 -> 2.5.0
Date: Thu, 27 Nov 2025 14:25:50 +0000
Message-ID: <465605.c3586147566@nixpkgs.nixlore.dev>
In-Reply-To: <465605@nixpkgs.nixlore.dev>
References: <465605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465605#issuecomment-3586147566
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for opam-publish:
```diff
diff --git a/pkgs/by-name/op/opam-publish/package.nix b/pkgs/by-name/op/opam-publish/package.nix
index e8014588aa33..fc68b05728ff 100644
--- a/pkgs/by-name/op/opam-publish/package.nix
+++ b/pkgs/by-name/op/opam-publish/package.nix
@@ -17,15 +17,15 @@ let
     ;
 in

-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "opam-publish";
-  version = "2.7.0";
+  version = "2.7.1";

   src = fetchFromGitHub {
     owner = "ocaml-opam";
     repo = "opam-publish";
-    rev = version;
-    hash = "sha256-Li7Js8mrxOrRNNuu8z4X+VXbuECfk7Gsgpy4d6R3RwU=";
+    tag = finalAttrs.version;
+    hash = "sha256-yaFkR+MxkN6/skXx9euKVjTGXk9DraxDj+/2XQuHK4I=";
   };

   buildInputs = [
@@ -38,14 +38,14 @@ buildDunePackage rec {
     github-unix
   ];

-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ocaml-opam/opam-publish";
     description = "Tool to ease contributions to opam repositories";
     mainProgram = "opam-publish";
-    license = with licenses; [
+    license = with lib.licenses; [
       lgpl21Only
       ocamlLgplLinkingException
     ];
-    maintainers = with maintainers; [ niols ];
+    maintainers = with lib.maintainers; [ niols ];
   };
-}
+})
```
for oui (still have some type error on cmdliner but im lazy and just want to wait for an upstream patch)
```diff
diff --git i/pkgs/development/ocaml-modules/oui/default.nix w/pkgs/development/ocaml-modules/oui/default.nix
index 98c9d2e12c73..a7276d49d056 100644
--- i/pkgs/development/ocaml-modules/oui/default.nix
+++ w/pkgs/development/ocaml-modules/oui/default.nix
@@ -15,17 +15,35 @@

 buildDunePackage (finalAttrs: {
   pname = "oui";
-  version = "0-unstable-2025-10-08";
-
-  minimalOCamlVersion = "4.10";
+  version = "0-unstable-2025-12-20";

   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocaml-universal-installer";
-    rev = "2fe2e33c3f8e1744fdd4dab04458043451bf9f62";
-    hash = "sha256-ALQIQ3Ab1Gs2xST9OwsO5IxixzgKlUg7uHZvfHMbv7Q=";
+    rev = "1220f883e5bdaf31f0708038b8c280126852deae";
+    hash = "sha256-Hi0fIvCJuKitFdtzPrTc5zVvHqxJKBbnOkSxRT43OGo=";
   };

+  patchPhase = ''
+    runHook prePatch
+
+    # https://github.com/ocaml/opam/blob/cb48c085211e76c73261f1e92cb06257579df18b/CHANGES#L192
+    substituteInPlace src/oui_lib/opam_frontend.ml \
+      --replace-fail 'OpamStd.String.starts_with' 'OpamCompat.String.starts_with'
+    substituteInPlace src/oui_lib/install_name_tool.ml \
+      --replace-fail 'OpamStd.String.starts_with' 'OpamCompat.String.starts_with'
+    substituteInPlace src/oui_lib/install_name_tool.ml \
+      --replace-fail 'OpamStd.String.ends_with' 'OpamCompat.String.ends_with'
+
+    # https://github.com/ocaml/opam/blob/cb48c085211e76c73261f1e92cb06257579df18b/CHANGES#L34
+    substituteInPlace src/opam-oui/main.ml \
+      --replace-fail 'open Cmdliner' 'module Cmdliner = OpamCmdliner
+open Cmdliner'
+    # more to do...
+
+    runHook postPatch
+  '';
+
   nativeBuildInputs = [
     ocaml-crunch
   ];
```
