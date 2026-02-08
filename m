From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] outline: move to pkgs/by-name
Date: Sun, 08 Feb 2026 11:00:14 +0000
Message-ID: <488278.patch.624ad7b8ccdd@nixpkgs.nixlore.dev>
In-Reply-To: <488278@nixpkgs.nixlore.dev>
References: <488278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488278/commits/624ad7b8ccdd81f487409509bcb05233f40341aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11b72f075355dfb07ae1d6e8fb7fa2e55214ba20)
---
 pkgs/by-name/ou/outline/package.nix       | 103 ++++++++++++++++++++++
 pkgs/servers/web-apps/outline/default.nix | 103 ----------------------
 pkgs/top-level/all-packages.nix           |   7 --
 3 files changed, 103 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/ou/outline/package.nix
 delete mode 100644 pkgs/servers/web-apps/outline/default.nix

diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
new file mode 100644
index 000000000000..1cd32fd1152a
--- /dev/null
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -0,0 +1,103 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  makeWrapper,
+  nix-update-script,
+  prefetch-yarn-deps,
+  fixup-yarn-lock,
+  nodejs,
+  yarn,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "outline";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "outline";
+    repo = "outline";
+    rev = "v${version}";
+    hash = "sha256-IaokSRFl2fOlDzLV0jNgKzATBCTwouLFG12Beeh6vI4=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    prefetch-yarn-deps
+    fixup-yarn-lock
+  ];
+  buildInputs = [
+    yarn
+    nodejs
+  ];
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-SLyEk78NEnMBFB0Wha9rot6j97l2/ZEGkc6Mtbn9/UM=";
+  };
+
+  configurePhase = ''
+    export HOME=$(mktemp -d)/yarn_home
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    export NODE_OPTIONS=--openssl-legacy-provider
+
+    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
+    fixup-yarn-lock yarn.lock
+
+    yarn install --offline \
+      --frozen-lockfile \
+      --ignore-engines --ignore-scripts
+    patchShebangs node_modules/
+    # apply upstream patches with `patch-package`
+    yarn run postinstall
+    yarn build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/outline
+    mv build server public node_modules $out/share/outline/
+
+    node_modules=$out/share/outline/node_modules
+    build=$out/share/outline/build
+    server=$out/share/outline/server
+
+    makeWrapper ${nodejs}/bin/node $out/bin/outline-server \
+      --add-flags $build/server/index.js \
+      --set NODE_ENV production \
+      --set NODE_PATH $node_modules \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]} # required to run migrations
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = {
+      basic-functionality = nixosTests.outline;
+    };
+    updateScript = nix-update-script { };
+    # alias for nix-update to be able to find and update this attribute
+    offlineCache = yarnOfflineCache;
+  };
+
+  meta = {
+    description = "Fastest wiki and knowledge base for growing teams. Beautiful, feature rich, and markdown compatible";
+    homepage = "https://www.getoutline.com/";
+    changelog = "https://github.com/outline/outline/releases";
+    license = lib.licenses.bsl11;
+    maintainers = with lib.maintainers; [
+      cab404
+      yrd
+    ];
+    teams = [ lib.teams.cyberus ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
deleted file mode 100644
index 1cd32fd1152a..000000000000
--- a/pkgs/servers/web-apps/outline/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  makeWrapper,
-  nix-update-script,
-  prefetch-yarn-deps,
-  fixup-yarn-lock,
-  nodejs,
-  yarn,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "outline";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "outline";
-    repo = "outline";
-    rev = "v${version}";
-    hash = "sha256-IaokSRFl2fOlDzLV0jNgKzATBCTwouLFG12Beeh6vI4=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    prefetch-yarn-deps
-    fixup-yarn-lock
-  ];
-  buildInputs = [
-    yarn
-    nodejs
-  ];
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
-    hash = "sha256-SLyEk78NEnMBFB0Wha9rot6j97l2/ZEGkc6Mtbn9/UM=";
-  };
-
-  configurePhase = ''
-    export HOME=$(mktemp -d)/yarn_home
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    export NODE_OPTIONS=--openssl-legacy-provider
-
-    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
-    fixup-yarn-lock yarn.lock
-
-    yarn install --offline \
-      --frozen-lockfile \
-      --ignore-engines --ignore-scripts
-    patchShebangs node_modules/
-    # apply upstream patches with `patch-package`
-    yarn run postinstall
-    yarn build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/outline
-    mv build server public node_modules $out/share/outline/
-
-    node_modules=$out/share/outline/node_modules
-    build=$out/share/outline/build
-    server=$out/share/outline/server
-
-    makeWrapper ${nodejs}/bin/node $out/bin/outline-server \
-      --add-flags $build/server/index.js \
-      --set NODE_ENV production \
-      --set NODE_PATH $node_modules \
-      --prefix PATH : ${lib.makeBinPath [ nodejs ]} # required to run migrations
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests = {
-      basic-functionality = nixosTests.outline;
-    };
-    updateScript = nix-update-script { };
-    # alias for nix-update to be able to find and update this attribute
-    offlineCache = yarnOfflineCache;
-  };
-
-  meta = {
-    description = "Fastest wiki and knowledge base for growing teams. Beautiful, feature rich, and markdown compatible";
-    homepage = "https://www.getoutline.com/";
-    changelog = "https://github.com/outline/outline/releases";
-    license = lib.licenses.bsl11;
-    maintainers = with lib.maintainers; [
-      cab404
-      yrd
-    ];
-    teams = [ lib.teams.cyberus ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fa4a3af4a09..0df373a95e03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9402,13 +9402,6 @@ with pkgs;
 
   nsdiff = perlPackages.nsdiff;
 
-  outline = callPackage ../servers/web-apps/outline (
-    lib.fix (super: {
-      yarn = yarn.override { inherit (super) nodejs; };
-      nodejs = nodejs_22;
-    })
-  );
-
   openafs = callPackage ../servers/openafs/1.8 { };
 
   openresty = callPackage ../servers/http/openresty {
