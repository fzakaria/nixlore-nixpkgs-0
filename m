From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slipshow: 0.9.0 -> 0.13.0
Date: Mon, 16 Nov 2026 19:06:35 +0000
Message-ID: <589124.patch.f7dd8cebfa43@nixpkgs.nixlore.dev>
In-Reply-To: <589124@nixpkgs.nixlore.dev>
References: <589124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589124/commits/f7dd8cebfa438b97e1bc6f954761e703b8a3051d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/sl/slipshow/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
index ec6a4039b7b8..89a0242dba3b 100644
--- a/pkgs/by-name/sl/slipshow/package.nix
+++ b/pkgs/by-name/sl/slipshow/package.nix
@@ -12,17 +12,17 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "slipshow";
-  version = "0.9.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "panglesd";
     repo = "slipshow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6i7zbfk0uBgwoXlg5fLvC+onZMYKBJwUd74FUakt3jc=";
+    hash = "sha256-BkGxclOb8QcLQCsGdBR+lPuuPcawTRb/RmQvDdsBSjs=";
   };
 
   postPatch = ''
-    substituteInPlace ./src/cli/main.ml \
+    substituteInPlace ./src/version/slipshow_version.ml \
       --replace-fail '%%VERSION%%' '${finalAttrs.version}'
   '';
 
@@ -31,28 +31,26 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   ];
 
   buildInputs = with ocamlPackages; [
+    ansi
     base64
     bos
     cmdliner
     dream
     fmt
     fpath
-    irmin-watcher
+    grace
     js_of_ocaml-lwt
+    linol
+    linol-lwt
     logs
     lwt
     magic-mime
     ppx_blob
     ppx_deriving_yojson
-    ppx_sexp_value
+    ppx_sexp_conv
     sexplib
   ];
 
-  # This check fails with cmdliner ≥ 2.0
-  preCheck = ''
-    rm -f test/compiler/dimension.t/run.t
-  '';
-
   doCheck = true;
 
   nativeCheckInputs = [ versionCheckHook ];
@@ -104,12 +102,13 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/panglesd/slipshow/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Engine for displaying slips, the next-gen version of slides";
+    downloadPage = "https://github.com/panglesd/slipshow";
     homepage = "https://slipshow.readthedocs.io/en/latest/index.html";
     license = lib.licenses.gpl3Only;
-    downloadPage = "https://github.com/panglesd/slipshow";
+    mainProgram = "slipshow";
     maintainers = [ lib.maintainers.ethancedwards8 ];
     teams = [ lib.teams.ngi ];
-    mainProgram = "slipshow";
   };
 })
