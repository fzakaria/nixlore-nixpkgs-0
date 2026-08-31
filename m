From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure-lsp: switch updater to nix-update-script
Date: Mon, 31 Aug 2026 11:04:33 +0000
Message-ID: <558353.patch.319ba6fe6689@nixpkgs.nixlore.dev>
In-Reply-To: <558353@nixpkgs.nixlore.dev>
References: <558353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558353/commits/319ba6fe66891a5604493987afc510372bdb2a14
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure-lsp/package.nix | 33 +++++--------------------
 1 file changed, 6 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/cl/clojure-lsp/package.nix b/pkgs/by-name/cl/clojure-lsp/package.nix
index ac1d94cff029..7d8fa1cc2b47 100644
--- a/pkgs/by-name/cl/clojure-lsp/package.nix
+++ b/pkgs/by-name/cl/clojure-lsp/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  stdenvNoCC,
   buildGraalvmNativeImage,
   fetchurl,
-  writeScript,
   writableTmpDirAsHomeHook,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGraalvmNativeImage (finalAttrs: {
@@ -34,30 +33,7 @@ buildGraalvmNativeImage (finalAttrs: {
     versionCheckHook
   ];
 
-  passthru.updateScript = writeScript "update-clojure-lsp" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts gnused jq nix
-
-    set -eu -o pipefail
-    source "${stdenvNoCC}/setup"
-
-    old_version="$(nix-instantiate --strict --json --eval -A clojure-lsp.version | jq -r .)"
-    latest_version="$(curl -s https://api.github.com/repos/clojure-lsp/clojure-lsp/releases/latest | jq -r .tag_name)"
-
-    if [[ $latest_version == $old_version ]]; then
-      echo "Already at latest version $old_version"
-      exit 0
-    fi
-
-    old_jar_hash="$(nix-instantiate --strict --json --eval -A clojure-lsp.jar.drvAttrs.outputHash | jq -r .)"
-
-    curl -o clojure-lsp-standalone.jar -sL "https://github.com/clojure-lsp/clojure-lsp/releases/download/$latest_version/clojure-lsp-standalone.jar"
-    new_jar_hash="$(nix-hash --flat --type sha256 clojure-lsp-standalone.jar | xargs -n1 nix --extra-experimental-features nix-command hash convert --hash-algo sha256)"
-
-    rm -f clojure-lsp-standalone.jar
-
-    update-source-version clojure-lsp "$latest_version" "$new_jar_hash"
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Language Server Protocol (LSP) for Clojure";
@@ -65,7 +41,10 @@ buildGraalvmNativeImage (finalAttrs: {
     changelog = "https://github.com/clojure-lsp/clojure-lsp/releases/tag/${finalAttrs.version}";
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ericdallo ];
+    maintainers = with lib.maintainers; [
+      ericdallo
+      jlesquembre
+    ];
     mainProgram = "clojure-lsp";
   };
 })
