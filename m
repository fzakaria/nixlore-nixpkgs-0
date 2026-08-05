From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] quarto: fix meta.license, install man page, add version check and update script
Date: Wed, 05 Aug 2026 18:28:20 +0000
Message-ID: <549623.patch.1c2e0a3960de@nixpkgs.nixlore.dev>
In-Reply-To: <549623@nixpkgs.nixlore.dev>
References: <549623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549623/commits/1c2e0a3960de18fe640d27e203ec9ae0a952e225
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.license claimed gpl2Plus. share/COPYING.md and share/COPYRIGHT in the 1.10.18 tarball both
state the MIT License, Copyright (c) 2020-2024 Posit Software, PBC.

Upstream installs its man page as share/man/quarto-man.man, which nixpkgs then gzipped in place;
man(1) only searches manN subdirectories, so `man quarto` never resolved. The file is already roff
and needs no conversion.

passthru.tests.quarto-check invoked the top-level quarto attribute, so quartoMinimal ran the test
against full quarto instead of itself; finalAttrs.finalPackage makes each override test its own
build and drops the quarto self-reference from the function arguments.

versionCheckHook runs the binary with --ignore-environment, which surfaced that bin/quarto shells
out to dirname, basename, uname, cat, readlink and mkdir. coreutils joins which on the wrapper's
PATH suffix so the launcher no longer depends on the caller's PATH.

updateScript follows pkgs/by-name/bu/bun/package.nix and loops meta.platforms with
--source-key=sources.$platform.

Validation: `nix-build -A quarto` runs versionCheckPhase successfully; `nix-build -A quartoMinimal`;
`man -l result/share/man/man1/quarto.1.gz` renders; `quarto.meta.license.spdxId` evaluates to MIT;
quartoMinimal.tests.quarto-check references quartoMinimal's own store path; the update script
exits cleanly on 1.10.18 being current.
---
 pkgs/by-name/qu/quarto/package.nix | 53 +++++++++++++++++++++++++++---
 1 file changed, 49 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index ffd93a79e227..c814358d89d1 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -7,18 +7,24 @@
   deno,
   fetchurl,
   dart-sass,
+  installShellFiles,
   rWrapper,
   rPackages,
   extraRPackages ? [ ],
   makeWrapper,
   runCommand,
   python3,
-  quarto,
   extraPythonPackages ? ps: [ ],
   sysctl,
   which,
   autoPatchelfHook,
   bashNonInteractive,
+  coreutils,
+  versionCheckHook,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
 }:
 
 let
@@ -59,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
+    installShellFiles
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
@@ -81,7 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default QUARTO_DART_SASS ${lib.getExe dart-sass} \
       --set-default QUARTO_TYPST ${lib.getExe typst} \
       --set-default QUARTO_DENO_DOM $out/bin/tools/${archDir}/deno_dom/${denoDomPlugin} \
-      --suffix PATH : ${lib.makeBinPath [ which ]} \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          which
+        ]
+      } \
       ${lib.optionalString (rWrapper != null) "--set-default QUARTO_R ${rWithPackages}/bin/R"} \
       ${
         lib.optionalString (python3 != null) "--set-default QUARTO_PYTHON ${pythonWithPackages}/bin/python3"
@@ -131,12 +143,20 @@ stdenv.mkDerivation (finalAttrs: {
     # pre-1.4 location, still probed by the VS Code extension
     ln -s ${archDir}/pandoc bin/tools/pandoc
 
+    # share/man also holds the qmd the page is generated from, which
+    # compressManPages would gzip in place for mandb to trip over
+    installManPage --name quarto.1 share/man/quarto-man.man
+    rm -r share/man
+
     mv bin/* $out/bin
     mv share/* $out/share
 
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     sources = {
       x86_64-linux = fetchurl {
@@ -162,10 +182,35 @@ stdenv.mkDerivation (finalAttrs: {
           }
           ''
             export HOME="$(mktemp -d)"
-            ${quarto}/bin/quarto check
+            ${lib.getExe finalAttrs.finalPackage} check
             touch $out
           '';
     };
+
+    updateScript = writeShellScript "update-quarto" ''
+      set -o errexit -o pipefail
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      NEW_VERSION=$(curl --fail --silent --show-error --location https://api.github.com/repos/quarto-dev/quarto-cli/releases/latest | jq '.tag_name | ltrimstr("v")' --raw-output)
+      # a truncated response still leaves jq at exit 0, and an empty version
+      # would reach update-source-version
+      if [[ -z "$NEW_VERSION" || "$NEW_VERSION" = "null" ]]; then
+          echo "Could not read the latest release tag from the GitHub API." >&2
+          exit 1
+      fi
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
+        update-source-version "''${UPDATE_NIX_ATTR_PATH:-quarto}" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
   };
 
   meta = {
@@ -177,7 +222,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://quarto.org/";
     changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       minijackson
       mrtarantoga
