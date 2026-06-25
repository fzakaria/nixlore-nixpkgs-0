From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydrogen-web{,-unwrapped}: migrate to by-name
Date: Thu, 25 Jun 2026 21:45:19 +0000
Message-ID: <535401.patch.e6d29683dd5b@nixpkgs.nixlore.dev>
In-Reply-To: <535401@nixpkgs.nixlore.dev>
References: <535401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535401/commits/e6d29683dd5bc6654003f669e39c33599b8ef9cb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../hydrogen-web/unwrapped.nix                | 74 -------------------
 .../hydrogen-web/wrapper.nix                  | 33 ---------
 .../hy/hydrogen-web-unwrapped/package.nix     | 74 +++++++++++++++++++
 pkgs/by-name/hy/hydrogen-web/package.nix      | 33 +++++++++
 pkgs/top-level/all-packages.nix               |  5 --
 5 files changed, 107 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix
 create mode 100644 pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix
 create mode 100644 pkgs/by-name/hy/hydrogen-web/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix b/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
deleted file mode 100644
index 56ba1f6bfe34..000000000000
--- a/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  yarn,
-  fixup-yarn-lock,
-  nodejs,
-  olm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hydrogen-web";
-  version = "0.5.0";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "element-hq";
-    repo = "hydrogen-web";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-pXrmWPp4/MYIS1FHEGzAxGbh4OnTaiPudg+NauvA6Vc=";
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-j+BwlmL0ncaccy9qQbzb9GpDRC4KB9MwOR2ISx+vbLE=";
-  };
-
-  nativeBuildInputs = [
-    yarn
-    fixup-yarn-lock
-    nodejs
-  ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$PWD/tmp
-    mkdir -p $HOME
-
-    fixup-yarn-lock yarn.lock
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-    patchShebangs node_modules
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn build --offline
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -R target $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Lightweight matrix client with legacy and mobile browser support";
-    homepage = "https://github.com/element-hq/hydrogen-web";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.all;
-    inherit (olm.meta) knownVulnerabilities;
-  };
-})
diff --git a/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix b/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix
deleted file mode 100644
index b6ff78f800d4..000000000000
--- a/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  jq,
-  hydrogen-web-unwrapped,
-  config,
-  conf ? config.hydrogen-web.conf or { },
-}:
-
-if conf == { } then
-  hydrogen-web-unwrapped
-else
-  stdenv.mkDerivation (finalAttrs: {
-    pname = "${hydrogen-web-unwrapped.pname}-wrapped";
-    inherit (hydrogen-web-unwrapped) version meta;
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    dontUnpack = true;
-
-    nativeBuildInputs = [ jq ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      ln -s ${hydrogen-web-unwrapped}/* $out
-      rm $out/config.json
-      jq -s '.[0] * $conf' "${hydrogen-web-unwrapped}/config.json" --argjson "conf" '${builtins.toJSON conf}' > "$out/config.json"
-
-      runHook postInstall
-    '';
-  })
diff --git a/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix b/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix
new file mode 100644
index 000000000000..56ba1f6bfe34
--- /dev/null
+++ b/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarn,
+  fixup-yarn-lock,
+  nodejs,
+  olm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hydrogen-web";
+  version = "0.5.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "element-hq";
+    repo = "hydrogen-web";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pXrmWPp4/MYIS1FHEGzAxGbh4OnTaiPudg+NauvA6Vc=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-j+BwlmL0ncaccy9qQbzb9GpDRC4KB9MwOR2ISx+vbLE=";
+  };
+
+  nativeBuildInputs = [
+    yarn
+    fixup-yarn-lock
+    nodejs
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$PWD/tmp
+    mkdir -p $HOME
+
+    fixup-yarn-lock yarn.lock
+    yarn config --offline set yarn-offline-mirror $offlineCache
+    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn build --offline
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R target $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Lightweight matrix client with legacy and mobile browser support";
+    homepage = "https://github.com/element-hq/hydrogen-web";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    inherit (olm.meta) knownVulnerabilities;
+  };
+})
diff --git a/pkgs/by-name/hy/hydrogen-web/package.nix b/pkgs/by-name/hy/hydrogen-web/package.nix
new file mode 100644
index 000000000000..b6ff78f800d4
--- /dev/null
+++ b/pkgs/by-name/hy/hydrogen-web/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  jq,
+  hydrogen-web-unwrapped,
+  config,
+  conf ? config.hydrogen-web.conf or { },
+}:
+
+if conf == { } then
+  hydrogen-web-unwrapped
+else
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "${hydrogen-web-unwrapped.pname}-wrapped";
+    inherit (hydrogen-web-unwrapped) version meta;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [ jq ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      ln -s ${hydrogen-web-unwrapped}/* $out
+      rm $out/config.json
+      jq -s '.[0] * $conf' "${hydrogen-web-unwrapped}/config.json" --argjson "conf" '${builtins.toJSON conf}' > "$out/config.json"
+
+      runHook postInstall
+    '';
+  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61e20e1d256c..ac7c76ff3e58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8897,11 +8897,6 @@ with pkgs;
 
   hachoir = with python3Packages; toPythonApplication hachoir;
 
-  inherit (callPackage ../applications/networking/instant-messengers/hydrogen-web { })
-    hydrogen-web
-    hydrogen-web-unwrapped
-    ;
-
   hledger = haskell.lib.compose.justStaticExecutables haskellPackages.hledger;
   hledger-iadd = haskell.lib.compose.justStaticExecutables haskellPackages.hledger-iadd;
   hledger-interest = haskell.lib.compose.justStaticExecutables haskellPackages.hledger-interest;
