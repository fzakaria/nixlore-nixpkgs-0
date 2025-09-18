From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] ci.eval.compare: extract a derivation for cmp-stats
Date: Thu, 18 Sep 2025 13:40:36 +0000
Message-ID: <444030.patch.bca0af6384ba@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/bca0af6384badaa410ed8e4b638ecb91fa8b77b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not very useful yet.

(cherry picked from commit 2fe7b1cec2214baf504309575b2a533082914ff4)
---
 ci/eval/compare/default.nix | 49 ++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 9 deletions(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 2c428a8ebd33..55aa7349f34b 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -5,7 +5,45 @@
   runCommand,
   writeText,
   python3,
+  stdenvNoCC,
+  makeWrapper,
 }:
+let
+  python = python3.withPackages (ps: [
+    ps.numpy
+    ps.pandas
+    ps.scipy
+  ]);
+
+  cmp-stats = stdenvNoCC.mkDerivation {
+    pname = "cmp-stats";
+    version = lib.trivial.release;
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/cmp-stats
+
+      cp ${./cmp-stats.py} "$out/share/cmp-stats/cmp-stats.py"
+
+      makeWrapper ${python.interpreter} "$out/bin/cmp-stats" \
+          --add-flags "$out/share/cmp-stats/cmp-stats.py"
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Performance comparison of Nix evaluation statistics";
+      license = lib.licenses.mit;
+      mainProgram = "cmp-stats";
+      maintainers = with lib.maintainers; [ philiptaron ];
+    };
+  };
+in
 {
   combinedDir,
   touchedFilesJson,
@@ -140,14 +178,7 @@ runCommand "compare"
     # Don't depend on -dev outputs to reduce closure size for CI.
     nativeBuildInputs = map lib.getBin [
       jq
-      (python3.withPackages (
-        ps: with ps; [
-          numpy
-          pandas
-          scipy
-        ]
-      ))
-
+      cmp-stats
     ];
     maintainers = builtins.toJSON maintainers;
     passAsFile = [ "maintainers" ];
@@ -181,7 +212,7 @@ runCommand "compare"
         echo
       } >> $out/step-summary.md
 
-      python3 ${./cmp-stats.py} >> $out/step-summary.md
+      cmp-stats >> $out/step-summary.md
 
     else
       # Package chunks are the same in both revisions
