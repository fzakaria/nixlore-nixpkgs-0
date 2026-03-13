From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmd: init at 2.8.3
Date: Fri, 13 Mar 2026 11:17:51 +0000
Message-ID: <499526.patch.d0c4210702be@nixpkgs.nixlore.dev>
In-Reply-To: <499526@nixpkgs.nixlore.dev>
References: <499526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499526/commits/d0c4210702beba76fdd2af298ebb0984d853077b
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/qm/qmd/package.nix | 119 ++++++++++++++++++++++++++++++++
 pkgs/by-name/qm/qmd/pin.json    |   9 +++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/qm/qmd/package.nix
 create mode 100644 pkgs/by-name/qm/qmd/pin.json

diff --git a/pkgs/by-name/qm/qmd/package.nix b/pkgs/by-name/qm/qmd/package.nix
new file mode 100644
index 000000000000..f33ff3576a9f
--- /dev/null
+++ b/pkgs/by-name/qm/qmd/package.nix
@@ -0,0 +1,119 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  bun,
+  makeWrapper,
+  sqlite,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qmd";
+  version = finalAttrs.passthru.pin.version;
+
+  src = fetchFromGitHub {
+    owner = "tobi";
+    repo = "qmd";
+    tag = "v${finalAttrs.version}";
+    hash = finalAttrs.passthru.pin.srcHash;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ sqlite ];
+  nativeInstallCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/qmd
+    mkdir -p $out/bin
+
+    ln -s ${finalAttrs.passthru.node_modules}/node_modules $out/lib/qmd/node_modules
+    cp -r src $out/lib/qmd/
+    cp package.json $out/lib/qmd/
+
+    makeWrapper ${bun}/bin/bun $out/bin/qmd \
+      --add-flags "run --prefer-offline --no-install --cwd $out/lib/qmd $out/lib/qmd/src/cli/qmd.ts" \
+      --set-default NODE_LLAMA_CPP_GPU false \
+      --set DYLD_LIBRARY_PATH "${sqlite.out}/lib" \
+      --set LD_LIBRARY_PATH "${
+        lib.makeLibraryPath (
+          [ sqlite ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            stdenv.cc.libc
+            stdenv.cc.cc.lib
+          ]
+        )
+      }"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    helpOutput="$($out/bin/qmd --help)"
+    grep -q "qmd collection add" <<< "$helpOutput"
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    pin = lib.importJSON ./pin.json;
+    node_modules = stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-node_modules";
+      inherit (finalAttrs) version src;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
+
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
+
+      dontConfigure = true;
+      buildPhase = ''
+        runHook preBuild
+
+        bun install --no-progress --ignore-scripts
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -R node_modules $out/
+
+        runHook postInstall
+      '';
+
+      dontPatchShebangs = true;
+      dontFixup = true;
+      outputHash = finalAttrs.passthru.pin.hashes.${stdenv.system};
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+  };
+
+  meta = {
+    description = "On-device search engine for markdown notes and knowledge bases";
+    homepage = "https://github.com/tobi/qmd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbek ];
+    mainProgram = "qmd";
+    platforms = builtins.attrNames finalAttrs.passthru.pin.hashes;
+  };
+})
diff --git a/pkgs/by-name/qm/qmd/pin.json b/pkgs/by-name/qm/qmd/pin.json
new file mode 100644
index 000000000000..a6d75cd3be74
--- /dev/null
+++ b/pkgs/by-name/qm/qmd/pin.json
@@ -0,0 +1,9 @@
+{
+  "version": "2.8.3",
+  "srcHash": "sha256-/7Z94r/9rXqzKlz/YkB6/nToSCPamV4Dnxm8EhelTDo=",
+  "hashes": {
+    "x86_64-linux": "sha256-YXsyoYh7zaKTX5VCqDH5ATB6r879AoWQpi0fHhnpbHM=",
+    "aarch64-darwin": "sha256-v687eUTtJM1tislyzHzq2Z+ZKLM/1BtZWLFm76+jWl8=",
+    "aarch64-linux": "sha256-OIPfzQ+uf7AscCiqB7qicc8i/4DqiWonla01kR2lfeA="
+  }
+}
