From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quint: 0.25.1 -> 0.29.0
Date: Mon, 20 Oct 2025 03:43:55 +0000
Message-ID: <453700.patch.c365e306b545@nixpkgs.nixlore.dev>
In-Reply-To: <453700@nixpkgs.nixlore.dev>
References: <453700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453700/commits/c365e306b545d4a1bb184375060149c0c8d5e3f5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quint/package.nix | 42 ++++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
index a08c6e35f12d..3c62a4d8426f 100644
--- a/pkgs/by-name/qu/quint/package.nix
+++ b/pkgs/by-name/qu/quint/package.nix
@@ -9,12 +9,18 @@
   jre,
   fetchzip,
   buildNpmPackage,
+  _experimental-update-script-combinators,
+  nix-update-script,
+  writeShellScript,
+  gnugrep,
+  nix-update,
+  common-updater-scripts,
 }:
 
 let
-  version = "0.25.1";
-  apalacheVersion = "0.47.2";
-  evaluatorVersion = "0.2.0";
+  version = "0.29.0";
+  apalacheVersion = "0.50.3";
+  evaluatorVersion = "0.3.0";
 
   metaCommon = {
     description = "Formal specification language with TLA+ semantics";
@@ -28,7 +34,7 @@ let
     owner = "informalsystems";
     repo = "quint";
     tag = "v${version}";
-    hash = "sha256-CYQesIoDlIGCKXIJ/hpZqOZBVd19Or5VEKVERchJz68=";
+    hash = "sha256-q2pahCsNNJEVivRBijFw5YUCWDzLAtZSYRgxaaROTLo=";
   };
 
   # Build the Quint CLI from source
@@ -40,7 +46,7 @@ let
 
     sourceRoot = "${src.name}/quint";
 
-    npmDepsHash = "sha256-FYNSr5B0/oJ4PbU/HUVqSdPG8kFvq4vRFnYwwdMf+jQ=";
+    npmDepsHash = "sha256-wbjktm7A1ey25rWbtBD5uvD1mM9vbwBhGIX5ECzJThI=";
 
     npmBuildScript = "compile";
 
@@ -82,7 +88,7 @@ let
   # Download Apalache. It runs on the JVM, so no need to build it from source.
   apalacheDist = fetchzip {
     url = "https://github.com/apalache-mc/apalache/releases/download/v${apalacheVersion}/apalache.tgz";
-    hash = "sha256-P0QOxB14OSlphqBALR1YL9WJ0XYaUYE/R52yZytVzds=";
+    hash = "sha256-pePoXbuJq1UNt0yY/Is3jFHtvvX3r/yjOoqG4clsgBw=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -113,6 +119,30 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    inherit
+      quint-cli
+      quint-evaluator
+      apalacheDist
+      apalacheVersion
+      ;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "quint-cli"
+        ];
+      })
+      (writeShellScript "update" ''
+        src=$(nix build --print-out-paths --no-link .#quint.src)
+        QUINT_EVALUATOR_VERSION=$(${lib.getExe gnugrep} -m1 "const QUINT_EVALUATOR_VERSION" $src/quint/src/quintRustWrapper.ts | sed -E "s/.*= 'v?([^']+)'.*/\1/")
+        ${lib.getExe nix-update} quint.quint-evaluator --version $QUINT_EVALUATOR_VERSION
+        DEFAULT_APALACHE_VERSION_TAG=$(${lib.getExe gnugrep} "DEFAULT_APALACHE_VERSION_TAG" $src/quint/src/apalache.ts | sed -E "s/.*= '([^']+)'.*/\1/")
+        ${lib.getExe' common-updater-scripts "update-source-version"} quint $DEFAULT_APALACHE_VERSION_TAG --version-key=apalacheVersion --source-key=apalacheDist --ignore-same-version --ignore-same-hash
+      '')
+    ];
+  };
+
   meta = metaCommon // {
     mainProgram = "quint";
   };
