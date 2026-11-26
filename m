From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin-3k: move to pkgs/by-name
Date: Thu, 26 Nov 2026 13:33:24 +0000
Message-ID: <593633.patch.cbd05cec0a95@nixpkgs.nixlore.dev>
In-Reply-To: <593633@nixpkgs.nixlore.dev>
References: <593633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593633/commits/cbd05cec0a9574be7b5decb30423d3d833d367f6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb19ff4f53300bf7229a0f2689c4b186495df770)
---
 pkgs/by-name/ol/olivetin-3k/package.nix | 137 +++++++++++++++++++++++
 pkgs/by-name/ol/olivetin-3k/update.sh   |   9 ++
 pkgs/by-name/ol/olivetin/3k.nix         | 141 ------------------------
 pkgs/by-name/ol/olivetin/update-3k.sh   |   9 --
 pkgs/top-level/all-packages.nix         |   2 -
 5 files changed, 146 insertions(+), 152 deletions(-)
 create mode 100644 pkgs/by-name/ol/olivetin-3k/package.nix
 create mode 100755 pkgs/by-name/ol/olivetin-3k/update.sh
 delete mode 100644 pkgs/by-name/ol/olivetin/3k.nix
 delete mode 100755 pkgs/by-name/ol/olivetin/update-3k.sh

diff --git a/pkgs/by-name/ol/olivetin-3k/package.nix b/pkgs/by-name/ol/olivetin-3k/package.nix
new file mode 100644
index 000000000000..da88e93f760b
--- /dev/null
+++ b/pkgs/by-name/ol/olivetin-3k/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  stdenvNoCC,
+  writableTmpDirAsHomeHook,
+  buf,
+  protoc-gen-go,
+  protoc-gen-go-grpc,
+  grpc-gateway,
+  buildNpmPackage,
+  installShellFiles,
+  versionCheckHook,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "olivetin";
+  version = "3000.22.0";
+
+  src = fetchFromGitHub {
+    owner = "OliveTin";
+    repo = "OliveTin";
+    tag = finalAttrs.version;
+    hash = "sha256-UNPLfYzz0Ad3oUycl4r16YAd0Jj+mZVnKOxA4nf4hGI=";
+  };
+
+  modRoot = "service";
+
+  vendorHash = "sha256-NYAEwN9k9DeXiU9yJySV+MsKa12H4DSDYHpBlaYMnAQ=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  gen = stdenvNoCC.mkDerivation {
+    pname = "olivetin-gen";
+    inherit (finalAttrs) version src;
+
+    nativeBuildInputs = [
+      writableTmpDirAsHomeHook
+      buf
+      protoc-gen-go
+      protoc-gen-go-grpc
+      grpc-gateway
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      pushd proto
+      buf generate
+      popd
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r service/gen $out
+
+      runHook postInstall
+    '';
+
+    postFixup = ''
+      find $out -type f -name '*.go' -exec \
+        sed -i -E 's|//.*protoc-gen-go(-grpc)? +v.*$||' {} +
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-4tdEtzcw81G1d8R8R1Y1VTZec+qQWJ9PN96Sh9tWGQU=";
+  };
+
+  webui = buildNpmPackage {
+    pname = "olivetin-webui";
+    inherit (finalAttrs) version src;
+
+    npmDepsHash = "sha256-2QPTOcvIsw80qdEA0awYDQxclvLQ/baspl5tXyTc0iM=";
+
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+
+    buildPhase = ''
+      runHook preBuild
+
+      make build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r dist $out
+
+      runHook postInstall
+    '';
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  preBuild = ''
+    ln -s ${finalAttrs.gen} gen
+    substituteInPlace internal/config/config.go \
+      --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${finalAttrs.webui}"'
+  '';
+
+  postInstall = ''
+    installManPage ../var/manpage/OliveTin.1.gz
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru = {
+    tests = { inherit (nixosTests) olivetin; };
+    releaseSeries = "3k";
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Gives safe and simple access to predefined shell commands from a web interface";
+    homepage = "https://www.olivetin.app/";
+    downloadPage = "https://github.com/OliveTin/OliveTin";
+    changelog = "https://github.com/OliveTin/OliveTin/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "OliveTin";
+  };
+})
diff --git a/pkgs/by-name/ol/olivetin-3k/update.sh b/pkgs/by-name/ol/olivetin-3k/update.sh
new file mode 100755
index 000000000000..7eea3164e2d8
--- /dev/null
+++ b/pkgs/by-name/ol/olivetin-3k/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update common-updater-scripts
+
+set -euo pipefail
+
+nix-update olivetin-3k --src-only
+update-source-version olivetin-3k --source-key=gen --ignore-same-version
+update-source-version olivetin-3k --source-key=webui.npmDeps --ignore-same-version
+update-source-version olivetin-3k --source-key=goModules --ignore-same-version
diff --git a/pkgs/by-name/ol/olivetin/3k.nix b/pkgs/by-name/ol/olivetin/3k.nix
deleted file mode 100644
index d481611572d8..000000000000
--- a/pkgs/by-name/ol/olivetin/3k.nix
+++ /dev/null
@@ -1,141 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  stdenvNoCC,
-  writableTmpDirAsHomeHook,
-  buf,
-  protoc-gen-go,
-  protoc-gen-go-grpc,
-  grpc-gateway,
-  buildNpmPackage,
-  installShellFiles,
-  versionCheckHook,
-  nixosTests,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "olivetin";
-  version = "3000.22.0";
-
-  src = fetchFromGitHub {
-    owner = "OliveTin";
-    repo = "OliveTin";
-    tag = finalAttrs.version;
-    hash = "sha256-UNPLfYzz0Ad3oUycl4r16YAd0Jj+mZVnKOxA4nf4hGI=";
-  };
-
-  modRoot = "service";
-
-  vendorHash = "sha256-NYAEwN9k9DeXiU9yJySV+MsKa12H4DSDYHpBlaYMnAQ=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  gen = stdenvNoCC.mkDerivation {
-    pname = "olivetin-gen";
-    inherit (finalAttrs) version src;
-
-    nativeBuildInputs = [
-      writableTmpDirAsHomeHook
-      buf
-      protoc-gen-go
-      protoc-gen-go-grpc
-      grpc-gateway
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      pushd proto
-      buf generate
-      popd
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r service/gen $out
-
-      runHook postInstall
-    '';
-
-    postFixup = ''
-      find $out -type f -name '*.go' -exec \
-        sed -i -E 's|//.*protoc-gen-go(-grpc)? +v.*$||' {} +
-    '';
-
-    outputHashMode = "recursive";
-    outputHash = "sha256-4tdEtzcw81G1d8R8R1Y1VTZec+qQWJ9PN96Sh9tWGQU=";
-  };
-
-  webui = buildNpmPackage {
-    pname = "olivetin-webui";
-    inherit (finalAttrs) version src;
-
-    npmDepsHash = "sha256-2QPTOcvIsw80qdEA0awYDQxclvLQ/baspl5tXyTc0iM=";
-
-    sourceRoot = "${finalAttrs.src.name}/frontend";
-
-    buildPhase = ''
-      runHook preBuild
-
-      make build
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r dist $out
-
-      runHook postInstall
-    '';
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  preBuild = ''
-    ln -s ${finalAttrs.gen} gen
-    substituteInPlace internal/config/config.go \
-      --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${finalAttrs.webui}"'
-  '';
-
-  postInstall = ''
-    installManPage ../var/manpage/OliveTin.1.gz
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "-version";
-  doInstallCheck = true;
-
-  passthru = {
-    tests.olivetin = nixosTests.olivetin.extendNixOS {
-      module = {
-        services.olivetin.package = finalAttrs.finalPackage;
-      };
-    };
-    releaseSeries = "3k";
-    updateScript = ./update-3k.sh;
-  };
-
-  meta = {
-    description = "Gives safe and simple access to predefined shell commands from a web interface";
-    homepage = "https://www.olivetin.app/";
-    downloadPage = "https://github.com/OliveTin/OliveTin";
-    changelog = "https://github.com/OliveTin/OliveTin/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ defelo ];
-    mainProgram = "OliveTin";
-  };
-})
diff --git a/pkgs/by-name/ol/olivetin/update-3k.sh b/pkgs/by-name/ol/olivetin/update-3k.sh
deleted file mode 100755
index 683d80cd9682..000000000000
--- a/pkgs/by-name/ol/olivetin/update-3k.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update common-updater-scripts
-
-set -euo pipefail
-
-nix-update olivetin-3k --src-only --override-filename
-update-source-version olivetin-3k --source-key=gen --ignore-same-version
-update-source-version olivetin-3k --source-key=webui.npmDeps --ignore-same-version
-update-source-version olivetin-3k --source-key=goModules --ignore-same-version
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f4c4368a4d8..b942cd0bfbed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11711,8 +11711,6 @@ with pkgs;
 
   radicle-node-unstable = callPackage ../by-name/ra/radicle-node/unstable.nix { };
 
-  olivetin-3k = callPackage ../by-name/ol/olivetin/3k.nix { };
-
   newlib-nano = newlib.override {
     nanoizeNewlib = true;
   };
