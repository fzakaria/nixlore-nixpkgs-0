From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocqPackages.LibHyps: 2.0.8 -> 4.0.0
Date: Fri, 20 Nov 2026 10:31:31 +0000
Message-ID: <590801.patch.a0c56ac7b307@nixpkgs.nixlore.dev>
In-Reply-To: <590801@nixpkgs.nixlore.dev>
References: <590801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590801/commits/a0c56ac7b307fe0e0cd49d3581dd4a0d6b18afeb
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/LibHyps/default.nix          | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocq-modules/LibHyps/default.nix b/pkgs/development/rocq-modules/LibHyps/default.nix
index 9e1efd4463d5..7d2006a2b18e 100644
--- a/pkgs/development/rocq-modules/LibHyps/default.nix
+++ b/pkgs/development/rocq-modules/LibHyps/default.nix
@@ -1,26 +1,35 @@
 {
   lib,
-  mkCoqDerivation,
-  coq,
+  mkRocqDerivation,
+  rocq-core,
   stdlib,
   version ? null,
 }:
 
-mkCoqDerivation {
+mkRocqDerivation {
   pname = "LibHyps";
   owner = "Matafou";
   inherit version;
-  defaultVersion = if (lib.versions.range "8.11" "9.0") coq.version then "2.0.8" else null;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with lib.versions;
+    lib.switch rocq-core.version [
+      (case (range "9.0" "9.3") "4.0.0")
+      (case (range "8.11" "9.0") "libhyps-2.0.8")
+    ] null;
   release = {
-    "2.0.8".hash = "sha256-u8T7ZWfgYNFBsIPss0uUS0oBvdlwPp3t5yYIMjYzfLc=";
+    "4.0.0".hash = "sha256-uC23nWdgwD5lw3gdwS4h5ZfK0uG+cboWWldNpedn2EA=";
+    "libhyps-2.0.8".hash = "sha256-u8T7ZWfgYNFBsIPss0uUS0oBvdlwPp3t5yYIMjYzfLc=";
   };
 
+  useCoqifVersion = v: v != null && v == "libhyps-2.0.8";
+
   configureScript = "./configure.sh";
 
   propagatedBuildInputs = [ stdlib ];
 
-  releaseRev = (v: "libhyps-${v}");
-
   meta = {
     description = "Hypotheses manipulation library";
     license = lib.licenses.mit;
