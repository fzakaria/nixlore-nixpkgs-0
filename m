From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.CertiRocq: fix build on darwin
Date: Tue, 11 Aug 2026 12:02:10 +0000
Message-ID: <551462.patch.72ea187e6453@nixpkgs.nixlore.dev>
In-Reply-To: <551462@nixpkgs.nixlore.dev>
References: <551462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551462/commits/72ea187e64535316e04a9c9919d327d8e3efbc74
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/coq-modules/CertiRocq/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/coq-modules/CertiRocq/default.nix b/pkgs/development/coq-modules/CertiRocq/default.nix
index cf012f592dfb..358b7ff3f29a 100644
--- a/pkgs/development/coq-modules/CertiRocq/default.nix
+++ b/pkgs/development/coq-modules/CertiRocq/default.nix
@@ -1,7 +1,5 @@
 {
   lib,
-  pkgs,
-  pkg-config,
   mkCoqDerivation,
   coq,
   wasmcert,
@@ -45,10 +43,6 @@ mkCoqDerivation {
   };
   releaseRev = v: "v${v}";
 
-  buildInputs = [
-    pkgs.clang
-  ];
-
   propagatedBuildInputs = [
     wasmcert
     compcert
@@ -57,10 +51,17 @@ mkCoqDerivation {
     metarocq-safechecker-plugin
   ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs ./configure.sh
     patchShebangs ./clean_extraction.sh
     patchShebangs ./make_plugin.sh
+
+    # drop after  https://github.com/CertiRocq/certirocq/pull/162
+    substituteInPlace runtime/Makefile \
+      --replace-fail "gcc -I /opt/homebrew/include" '$(CC)'
+    substituteInPlace clean_extraction.sh \
+      --replace-fail "mv aST.ml AST.ml" "mv aST.ml AST.ml.tmp && mv AST.ml.tmp AST.ml" \
+      --replace-fail "mv aST.mli AST.mli" "mv aST.mli AST.mli.tmp && mv AST.mli.tmp AST.mli"
   '';
 
   configurePhase = ''
