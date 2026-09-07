From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] common-updater-scripts: refactor package and add checkPhase
Date: Mon, 07 Sep 2026 13:35:55 +0000
Message-ID: <560889.patch.660d1a72f00d@nixpkgs.nixlore.dev>
In-Reply-To: <560889@nixpkgs.nixlore.dev>
References: <560889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560889/commits/660d1a72f00d9f62018204c8906e5199247d6904
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/scripts.nix | 104 ++++++++++++++++++++++++--------
 1 file changed, 78 insertions(+), 26 deletions(-)

diff --git a/pkgs/common-updater/scripts.nix b/pkgs/common-updater/scripts.nix
index c84eced0a007..b2be117262f1 100644
--- a/pkgs/common-updater/scripts.nix
+++ b/pkgs/common-updater/scripts.nix
@@ -1,7 +1,11 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
+  shellcheck,
+  installShellFiles,
   makeWrapper,
+  runtimeShellPackage,
+
   coreutils,
   diffutils,
   git,
@@ -9,15 +13,30 @@
   gnused,
   jq,
   nix,
+  curl,
+  python3,
   python3Packages,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   name = "common-updater-scripts";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontUpdateAutotoolsGnuConfigScripts = true;
+
   nativeBuildInputs = [
     makeWrapper
     python3Packages.wrapPython
+    installShellFiles
+  ];
+
+  buildInputs = [
+    python3
+    runtimeShellPackage
   ];
 
   pythonPath = [
@@ -25,31 +44,64 @@ stdenv.mkDerivation {
     python3Packages.requests
   ];
 
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ${./scripts}/* $out/bin
-
-    # wrap non python scripts
-    for f in $out/bin/*; do
-      if ! (head -n1 "$f" | grep -q '#!.*/env.*\(python\|pypy\)'); then
-        wrapProgram $f --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            diffutils
-            git
-            gnugrep
-            gnused
-            jq
-            nix
-          ]
-        }
-      fi
+  pythonScripts = [
+    "list-directory-versions"
+  ];
+
+  bashScripts = [
+    "list-archive-two-levels-versions"
+    "list-git-tags"
+    "mark-broken"
+    "update-source-version"
+  ];
+
+  src = ./scripts;
+
+  installPhase =
+    let
+      bashScriptInputs = [
+        coreutils
+        diffutils
+        git
+        gnugrep
+        gnused
+        jq
+        nix
+        curl
+      ];
+    in
+    ''
+      runHook preInstall
+
+      installBin "''${bashScripts[@]}" "''${pythonScripts[@]}"
+
+      # wrap non python scripts
+      for f in ''${bashScripts[@]}; do
+        wrapProgram $out/bin/$f --prefix PATH : "${lib.makeBinPath bashScriptInputs}"
+      done
+
+      # wrap python scripts
+      buildPythonPath "''${pythonPath[*]}"
+      for f in ''${pythonScripts[@]}; do
+        patchPythonScript $out/bin/$f
+        wrapProgram $out/bin/$f --prefix PATH : "${lib.makeBinPath [ nix ]}"
+      done
+
+      runHook postInstall
+    '';
+
+  # TODO: fix ShellCheck bugs and enable
+  doCheck = false;
+  nativeCheckInputs = [ shellcheck ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    for file in ''${bashScripts[@]}; do
+      printf "checking '%s' with shellcheck...\n" "$file"
+      shellcheck "$file"
     done
 
-    # wrap python scripts
-    makeWrapperArgs+=( --prefix PATH : "${lib.makeBinPath [ nix ]}" )
-    wrapPythonPrograms
+    runHook postCheck
   '';
 }
