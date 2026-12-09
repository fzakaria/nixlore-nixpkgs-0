From: "Cyril Cohen" <cyril.cohen@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.vsrocq-language-server: 2.4.3 -> 2.5.1
Date: Wed, 09 Dec 2026 13:11:32 +0000
Message-ID: <599824.patch.cf4c8495a339@nixpkgs.nixlore.dev>
In-Reply-To: <599824@nixpkgs.nixlore.dev>
References: <599824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599824/commits/cf4c8495a3399b65b5235ddc871750d316527492
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/memprof-limits/default.nix           |  7 ++++---
 .../rocq-modules/vsrocq-language-server/default.nix    | 10 +++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 2ced27cce3d3..93238d5ed187 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -3,18 +3,20 @@
   buildDunePackage,
   fetchFromGitLab,
   ocaml,
+  cppo,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "memprof-limits";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitLab {
     owner = "gadmm";
     repo = "memprof-limits";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
+    hash = "sha256-k/uB1jDQtE/PkVPU8zg8cpOmlPttTWVpKerQ0HuWfuI=";
   };
+  nativeBuildInputs = [ cppo ];
 
   minimalOCamlVersion = "4.12";
 
@@ -23,6 +25,5 @@ buildDunePackage (finalAttrs: {
     description = "Memory limits, allocation limits, and thread cancellation for OCaml";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ alizter ];
-    broken = !(lib.versionOlder ocaml.version "5.0.0");
   };
 })
diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
index 8818677795b6..64c0c3c2cc5a 100644
--- a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
+++ b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
@@ -17,7 +17,7 @@ let
     in
     lib.switch rocq-core.rocq-version [
       # When updating the default version here, also update the VsRocq VS Code extension
-      (case (lib.versions.range "8.18" "9.1") "2.4.3")
+      (case (lib.versions.range "8.18" "9.3") "2.5.1")
     ] null;
   location = {
     domain = "github.com";
@@ -25,14 +25,12 @@ let
     repo = "vsrocq";
   };
   fetch = metaFetch {
-    release."2.3.0".rev = "v2.3.0";
     release."2.3.0".sha256 = "sha256-BZLxcCmSGFf04eUmlJXnyxmg4hTwpFaPaIik4VD444M=";
-    release."2.3.3".rev = "v2.3.3";
     release."2.3.3".sha256 = "sha256-wgn28wqWhZS4UOLUblkgXQISgLV+XdSIIEMx9uMT/ig=";
-    release."2.3.4".rev = "v2.3.4";
     release."2.3.4".sha256 = "sha256-v1hQjE8U1o2VYOlUjH0seIsNG+NrMNZ8ixt4bQNyGvI=";
-    release."2.4.3".rev = "v2.4.3";
     release."2.4.3".sha256 = "sha256-R/fpTiYZ9uvtKQcWD4jwUZPvUrcdvHc/wpoTrdkEQoQ=";
+    release."2.5.1".sha256 = "sha256-4s0L0JHUR7u5wvhexIG7SduJlq4LKejjX2bkIipvNXw=";
+    releaseRev = v: "v" + v;
     inherit location;
   };
   fetched = fetch (if version != null then version else defaultVersion);
@@ -62,6 +60,8 @@ ocamlPackages.buildDunePackage {
     lsp
     sel
     ppx_optcomp
+    ppx_blob
+    memprof-limits
   ]);
   preBuild = ''
     make dune-files
