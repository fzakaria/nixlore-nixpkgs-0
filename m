From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] bluesky-pds: rename from pds
Date: Wed, 20 Aug 2025 16:40:43 +0000
Message-ID: <435318.patch.4f392f43e8e3@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/4f392f43e8e3f68928db65ae3a6dc5d9a6ae74f2
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesky-pds/package.nix | 98 +++++++++++++++++++++++++
 pkgs/by-name/pd/pds/package.nix         | 98 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 99 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/bl/bluesky-pds/package.nix
 delete mode 100644 pkgs/by-name/pd/pds/package.nix

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
new file mode 100644
index 000000000000..ece0d582c89f
--- /dev/null
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -0,0 +1,98 @@
+{
+  stdenv,
+  makeBinaryWrapper,
+  removeReferencesTo,
+  srcOnly,
+  python3,
+  pnpm_9,
+  fetchFromGitHub,
+  nodejs,
+  vips,
+  pkg-config,
+  nixosTests,
+  lib,
+}:
+
+let
+  nodeSources = srcOnly nodejs;
+  pythonEnv = python3.withPackages (p: [ p.setuptools ]);
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pds";
+  version = "0.4.158";
+
+  src = fetchFromGitHub {
+    owner = "bluesky-social";
+    repo = "pds";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TesrTKAP2wIQ+H6srvVbS6GF/7Be2xJa1dn/krScPOs=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/service";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    pythonEnv
+    pkg-config
+    pnpm_9.configHook
+    removeReferencesTo
+  ];
+
+  # Required for `sharp` NPM dependency
+  buildInputs = [ vips ];
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    fetcherVersion = 1;
+    hash = "sha256-+ESVGrgXNCQWOhqH4PM5lKQKcxE/5zxRmIboDZxgxcc=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd ./node_modules/.pnpm/better-sqlite3@*/node_modules/better-sqlite3
+    npm run build-release --offline --nodedir="${nodeSources}"
+    find build -type f -exec remove-references-to -t "${nodeSources}" {} \;
+    popd
+
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/pds" \
+      --add-flags --enable-source-maps \
+      --add-flags "$out/lib/pds/index.js" \
+      --set-default NODE_ENV production
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/pds}
+    mv node_modules $out/lib/pds
+    mv index.js $out/lib/pds
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) pds;
+  };
+
+  meta = {
+    description = "Bluesky Personal Data Server (PDS)";
+    homepage = "https://github.com/bluesky-social/pds";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ t4ccer ];
+    platforms = lib.platforms.unix;
+    mainProgram = "pds";
+  };
+})
diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
deleted file mode 100644
index ece0d582c89f..000000000000
--- a/pkgs/by-name/pd/pds/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  stdenv,
-  makeBinaryWrapper,
-  removeReferencesTo,
-  srcOnly,
-  python3,
-  pnpm_9,
-  fetchFromGitHub,
-  nodejs,
-  vips,
-  pkg-config,
-  nixosTests,
-  lib,
-}:
-
-let
-  nodeSources = srcOnly nodejs;
-  pythonEnv = python3.withPackages (p: [ p.setuptools ]);
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pds";
-  version = "0.4.158";
-
-  src = fetchFromGitHub {
-    owner = "bluesky-social";
-    repo = "pds";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-TesrTKAP2wIQ+H6srvVbS6GF/7Be2xJa1dn/krScPOs=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/service";
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    nodejs
-    pythonEnv
-    pkg-config
-    pnpm_9.configHook
-    removeReferencesTo
-  ];
-
-  # Required for `sharp` NPM dependency
-  buildInputs = [ vips ];
-
-  pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      sourceRoot
-      ;
-    fetcherVersion = 1;
-    hash = "sha256-+ESVGrgXNCQWOhqH4PM5lKQKcxE/5zxRmIboDZxgxcc=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    pushd ./node_modules/.pnpm/better-sqlite3@*/node_modules/better-sqlite3
-    npm run build-release --offline --nodedir="${nodeSources}"
-    find build -type f -exec remove-references-to -t "${nodeSources}" {} \;
-    popd
-
-    makeWrapper "${lib.getExe nodejs}" "$out/bin/pds" \
-      --add-flags --enable-source-maps \
-      --add-flags "$out/lib/pds/index.js" \
-      --set-default NODE_ENV production
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,lib/pds}
-    mv node_modules $out/lib/pds
-    mv index.js $out/lib/pds
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) pds;
-  };
-
-  meta = {
-    description = "Bluesky Personal Data Server (PDS)";
-    homepage = "https://github.com/bluesky-social/pds";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ t4ccer ];
-    platforms = lib.platforms.unix;
-    mainProgram = "pds";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1e756e9f0180..d9fe32914892 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1584,6 +1584,7 @@ mapAliases {
   pcsctools = pcsc-tools; # Added 2023-12-07
   pcsxr = throw "pcsxr was removed as it has been abandoned for over a decade; please use DuckStation, Mednafen, or the RetroArch PCSX ReARMed core"; # Added 2024-08-20
   pdf4tcl = tclPackages.pdf4tcl; # Added 2024-10-02
+  pds = lib.warnOnInstantiate "'pds' has been renamed to 'bluesky-pds'" bluesky-pds; # Added 2025-08-20
   peach = asouldocs; # Added 2022-08-28
   percona-server_innovation = lib.warnOnInstantiate "Percona upstream has decided to skip all Innovation releases of MySQL and only release LTS versions." percona-server; # Added 2024-10-13
   percona-server_lts = percona-server; # Added 2024-10-13
