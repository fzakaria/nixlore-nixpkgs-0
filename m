From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stanc: 2.39.0 -> 2.40.0
Date: Wed, 16 Sep 2026 21:56:36 +0000
Message-ID: <564038.patch.20ab77427704@nixpkgs.nixlore.dev>
In-Reply-To: <564038@nixpkgs.nixlore.dev>
References: <564038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564038/commits/20ab77427704dc393713b2073b1dc884c05b1fcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/st/stanc/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stanc/package.nix b/pkgs/by-name/st/stanc/package.nix
index f2a82d21680a..ced9010b8759 100644
--- a/pkgs/by-name/st/stanc/package.nix
+++ b/pkgs/by-name/st/stanc/package.nix
@@ -2,39 +2,53 @@
   lib,
   fetchFromGitHub,
   ocamlPackages,
+  versionCheckHook,
 }:
 
 ocamlPackages.buildDunePackage rec {
   pname = "stanc";
-  version = "2.39.0";
+  version = "2.40.0";
 
-  minimalOCamlVersion = "4.12";
+  minimalOCamlVersion = "5.3";
 
   src = fetchFromGitHub {
     owner = "stan-dev";
     repo = "stanc3";
     tag = "v${version}";
-    hash = "sha256-ZAH9uFEZu75BC2xYGUXg62RHiADmKYBYP2Nt8bwEVRY=";
+    hash = "sha256-Xr7ulBens9qTVvkHwmGu/dDgXGInp7BJN13BKi/adko=";
   };
 
+  postPatch = ''
+    substituteInPlace src/driver/Entry.ml src/stanc/CLI.ml src/stan_math_backend/Lower_program.ml \
+      --replace-fail '%%NAME%%' 'stanc' \
+      --replace-fail '%%VERSION%%' 'v${version}'
+  '';
+
   nativeBuildInputs = with ocamlPackages; [
     cmdliner
     menhir
   ];
 
   buildInputs = with ocamlPackages; [
-    core_unix
+    cmdliner
+    fmt
     menhirLib
+    ppx_compare
     ppx_deriving
-    fmt
+    ppx_expect_nobase
+    ppx_sexp_conv
+    sexplib0
     yojson
-    cmdliner
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/stan-dev/stanc3";
     description = "Stan compiler and utilities";
     license = lib.licenses.bsd3;
+    mainProgram = "stanc";
     maintainers = with lib.maintainers; [ wegank ];
     platforms = lib.platforms.unix;
   };
