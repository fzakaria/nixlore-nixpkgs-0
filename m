From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] opencloud-production: init at 7.2.3
Date: Fri, 21 Aug 2026 10:22:30 +0000
Message-ID: <555011.patch.216c3f366e9d@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/216c3f366e9d616a8d75d5d45a22e87433272f56
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refactor opencloud package into generic packages, like it was done for forgejo
---
 pkgs/by-name/op/opencloud/generic.nix    | 247 +++++++++++++++++++++++
 pkgs/by-name/op/opencloud/package.nix    | 241 +---------------------
 pkgs/by-name/op/opencloud/production.nix |   9 +
 pkgs/top-level/all-packages.nix          |   2 +
 4 files changed, 266 insertions(+), 233 deletions(-)
 create mode 100644 pkgs/by-name/op/opencloud/generic.nix
 create mode 100644 pkgs/by-name/op/opencloud/production.nix

diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
new file mode 100644
index 000000000000..e97087a1d979
--- /dev/null
+++ b/pkgs/by-name/op/opencloud/generic.nix
@@ -0,0 +1,247 @@
+{
+  version,
+  production ? false,
+  hash,
+  webVersion,
+  webHash,
+  webPnpmDepsHash,
+  idpWebPnpmDepsHash,
+  nixUpdateExtraArgs ? [ ],
+}:
+
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  ncurses,
+  gettext,
+  pigeon,
+  protoc-go-inject-tag,
+  libxcrypt,
+  vips,
+  pkg-config,
+  nixosTests,
+  nix-update-script,
+  versionCheckHook,
+  stdenvNoCC,
+  nodejs,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmBuildHook,
+  pnpmConfigHook,
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "opencloud";
+    tag = "v${version}";
+    inherit hash;
+  };
+  bingoBinsMakefile = builtins.concatStringsSep "\n" (
+    lib.mapAttrsToList (n: v: "${n} := ${v}\n\\$(${n}):") {
+      GO_XGETTEXT = "xgettext";
+      # no need to generate mocks, as they are in-repo already
+      MOCKERY = "true";
+      PIGEON = "pigeon";
+      PROTOC_GO_INJECT_TAG = "protoc-go-inject-tag";
+    }
+  );
+  web = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "opencloud-web";
+    version = webVersion;
+
+    src = fetchFromGitHub {
+      owner = "opencloud-eu";
+      repo = "web";
+      tag = "v${finalAttrs.version}";
+      hash = webHash;
+    };
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      pnpm = pnpm_11;
+      fetcherVersion = 4;
+      hash = webPnpmDepsHash;
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_11
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir $out
+      cp -r dist/* $out
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Web UI for OpenCloud built with Vue.js and TypeScript";
+      homepage = "https://github.com/opencloud-eu/web";
+      changelog = "https://github.com/opencloud-eu/web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [
+        christoph-heiss
+        k900
+      ];
+      platforms = lib.platforms.all;
+    };
+  });
+
+  idp-web = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "opencloud-idp-web";
+
+    inherit src version;
+
+    pnpmRoot = "services/idp";
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      pnpm = pnpm_11;
+      sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
+      fetcherVersion = 4;
+      hash = idpWebPnpmDepsHash;
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpmBuildHook
+      pnpm_11
+    ];
+
+    postBuild = ''
+      mkdir -p services/idp/assets/identifier/static
+      cp -v services/idp/src/images/favicon.svg services/idp/assets/identifier/static/favicon.svg
+      cp -v services/idp/src/images/icon-lilac.svg services/idp/assets/identifier/static/icon-lilac.svg
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+      cp -r services/idp/assets $out
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "OpenCloud - IDP Web UI";
+      homepage = "https://github.com/opencloud-eu/opencloud";
+      changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        christoph-heiss
+        k900
+      ];
+      platforms = lib.platforms.all;
+    };
+  });
+in
+buildGoModule (finalAttrs: {
+  inherit version src;
+  pname = "opencloud" + lib.optionalString production "-production";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    echo "${bingoBinsMakefile}" >.bingo/Variables.mk
+
+    # tries to build web assets, done separately
+    substituteInPlace services/idp/Makefile \
+      --replace-fail 'node-generate-prod: assets' 'node-generate-prod:'
+    # tries to download something web assets ..
+    substituteInPlace services/web/Makefile \
+      --replace-fail 'node-generate-prod: download-assets' 'node-generate-prod:'
+
+    # tries to build some random binaries off the internet and
+    # no need to build protobuf bindings anyway, as they are in-repo already
+    sed -i -e '/\$(BINGO) get/d' -e '/\$(BUF) generate/d' .make/protobuf.mk
+  '';
+
+  vendorHash = null;
+
+  preConfigure = ''
+    export HOME=$(mktemp -d)
+    make generate
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/opencloud-eu/opencloud/pkg/version.String=nixos"
+    "-X"
+    "github.com/opencloud-eu/opencloud/pkg/version.Tag=${finalAttrs.version}"
+    "-X"
+    "github.com/opencloud-eu/opencloud/pkg/version.Date=19700101"
+  ];
+
+  tags = [ "enable_vips" ];
+
+  nativeBuildInputs = [
+    ncurses
+    gettext
+    pigeon
+    protoc-go-inject-tag
+    pkg-config
+  ];
+
+  buildInputs = [
+    libxcrypt
+    vips
+  ];
+
+  # wants testcontainers and docker, and we don't have a good way to skip tests
+  # based on package name and not test name
+  preCheck = ''
+    rm services/search/pkg/opensearch/*_test.go
+  '';
+
+  # The activitylog tests start a local NATS server.
+  __darwinAllowLocalNetworking = true;
+
+  env = {
+    # avoids 'make generate' calling `git`, otherwise no-op
+    STRING = finalAttrs.version;
+    VERSION = finalAttrs.version;
+    # avoids weird test failure
+    AUTOMEMLIMIT = "off";
+  };
+
+  excludedPackages = [ "tests/*" ];
+
+  passthru = {
+    inherit web idp-web;
+    tests = { inherit (nixosTests) opencloud; }; # TODO: parametrize
+    updateScript = nix-update-script { }; # TODO: nixUpdateExtraArgs
+  };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "version" ];
+
+  meta = {
+    description = "OpenCloud gives you a secure and private way to store, access, and share your files";
+    homepage = "https://github.com/opencloud-eu/opencloud";
+    changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      christoph-heiss
+      k900
+    ];
+    mainProgram = "opencloud";
+  };
+})
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 553e445785e9..c3668d1fdcae 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,234 +1,9 @@
-{
-  lib,
-  callPackage,
-  buildGoModule,
-  fetchFromGitHub,
-  ncurses,
-  gettext,
-  pigeon,
-  protoc-go-inject-tag,
-  libxcrypt,
-  vips,
-  pkg-config,
-  nixosTests,
-  nix-update-script,
-  versionCheckHook,
-  stdenvNoCC,
-  nodejs,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmBuildHook,
-  pnpmConfigHook,
-}:
-
-let
+import ./generic.nix {
   version = "7.5.0";
-  src = fetchFromGitHub {
-    owner = "opencloud-eu";
-    repo = "opencloud";
-    tag = "v${version}";
-    hash = "sha256-OMQuNfm9xqXaDexuoDRvvSEoEb7hXEMF7ynRU3CawbI=";
-  };
-  bingoBinsMakefile = builtins.concatStringsSep "\n" (
-    lib.mapAttrsToList (n: v: "${n} := ${v}\n\\$(${n}):") {
-      GO_XGETTEXT = "xgettext";
-      # no need to generate mocks, as they are in-repo already
-      MOCKERY = "true";
-      PIGEON = "pigeon";
-      PROTOC_GO_INJECT_TAG = "protoc-go-inject-tag";
-    }
-  );
-  web = stdenvNoCC.mkDerivation (finalAttrs: {
-    pname = "opencloud-web";
-    version = "7.4.0";
-
-    src = fetchFromGitHub {
-      owner = "opencloud-eu";
-      repo = "web";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-idoR5R97k5ZfYBh7vboXzg2CdbVX5TBPrpL6s1k9qPA=";
-    };
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
-      fetcherVersion = 4;
-      hash = "sha256-h2QNq51GE8qnLsvPhDobzT/8am0jzbW6Mx6tnungY/k=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_11
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-      pnpm build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir $out
-      cp -r dist/* $out
-      runHook postInstall
-    '';
-
-    passthru.updateScript = nix-update-script { };
-
-    meta = {
-      description = "Web UI for OpenCloud built with Vue.js and TypeScript";
-      homepage = "https://github.com/opencloud-eu/web";
-      changelog = "https://github.com/opencloud-eu/web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-      license = lib.licenses.agpl3Only;
-      maintainers = with lib.maintainers; [
-        christoph-heiss
-        k900
-      ];
-      platforms = lib.platforms.all;
-    };
-  });
-
-  idp-web = stdenvNoCC.mkDerivation (finalAttrs: {
-    pname = "opencloud-idp-web";
-
-    inherit src version;
-
-    pnpmRoot = "services/idp";
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
-      sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
-      fetcherVersion = 4;
-      hash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpmBuildHook
-      pnpm_11
-    ];
-
-    postBuild = ''
-      mkdir -p services/idp/assets/identifier/static
-      cp -v services/idp/src/images/favicon.svg services/idp/assets/identifier/static/favicon.svg
-      cp -v services/idp/src/images/icon-lilac.svg services/idp/assets/identifier/static/icon-lilac.svg
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir $out
-      cp -r services/idp/assets $out
-
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "OpenCloud - IDP Web UI";
-      homepage = "https://github.com/opencloud-eu/opencloud";
-      changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [
-        christoph-heiss
-        k900
-      ];
-      platforms = lib.platforms.all;
-    };
-  });
-in
-buildGoModule (finalAttrs: {
-  inherit version src;
-  pname = "opencloud";
-  postPatch = ''
-    echo "${bingoBinsMakefile}" >.bingo/Variables.mk
-
-    # tries to build web assets, done separately
-    substituteInPlace services/idp/Makefile \
-      --replace-fail 'node-generate-prod: assets' 'node-generate-prod:'
-    # tries to download something web assets ..
-    substituteInPlace services/web/Makefile \
-      --replace-fail 'node-generate-prod: download-assets' 'node-generate-prod:'
-
-    # tries to build some random binaries off the internet and
-    # no need to build protobuf bindings anyway, as they are in-repo already
-    sed -i -e '/\$(BINGO) get/d' -e '/\$(BUF) generate/d' .make/protobuf.mk
-  '';
-
-  vendorHash = null;
-
-  preConfigure = ''
-    export HOME=$(mktemp -d)
-    make generate
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "github.com/opencloud-eu/opencloud/pkg/version.String=nixos"
-    "-X"
-    "github.com/opencloud-eu/opencloud/pkg/version.Tag=${finalAttrs.version}"
-    "-X"
-    "github.com/opencloud-eu/opencloud/pkg/version.Date=19700101"
-  ];
-
-  tags = [ "enable_vips" ];
-
-  nativeBuildInputs = [
-    ncurses
-    gettext
-    pigeon
-    protoc-go-inject-tag
-    pkg-config
-  ];
-
-  buildInputs = [
-    libxcrypt
-    vips
-  ];
-
-  # wants testcontainers and docker, and we don't have a good way to skip tests
-  # based on package name and not test name
-  preCheck = ''
-    rm services/search/pkg/opensearch/*_test.go
-  '';
-
-  # The activitylog tests start a local NATS server.
-  __darwinAllowLocalNetworking = true;
-
-  env = {
-    # avoids 'make generate' calling `git`, otherwise no-op
-    STRING = finalAttrs.version;
-    VERSION = finalAttrs.version;
-    # avoids weird test failure
-    AUTOMEMLIMIT = "off";
-  };
-
-  excludedPackages = [ "tests/*" ];
-
-  passthru = {
-    inherit web idp-web;
-    tests = { inherit (nixosTests) opencloud; };
-    updateScript = nix-update-script { };
-  };
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = [ "version" ];
-
-  meta = {
-    description = "OpenCloud gives you a secure and private way to store, access, and share your files";
-    homepage = "https://github.com/opencloud-eu/opencloud";
-    changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      christoph-heiss
-      k900
-    ];
-    mainProgram = "opencloud";
-  };
-})
+  production = false;
+  hash = "sha256-OMQuNfm9xqXaDexuoDRvvSEoEb7hXEMF7ynRU3CawbI=";
+  webVersion = "7.4.0";
+  webHash = "sha256-idoR5R97k5ZfYBh7vboXzg2CdbVX5TBPrpL6s1k9qPA=";
+  webPnpmDepsHash = "sha256-h2QNq51GE8qnLsvPhDobzT/8am0jzbW6Mx6tnungY/k=";
+  idpWebPnpmDepsHash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
+}
diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
new file mode 100644
index 000000000000..123376bb590f
--- /dev/null
+++ b/pkgs/by-name/op/opencloud/production.nix
@@ -0,0 +1,9 @@
+import ./generic.nix {
+  version = "7.2.3";
+  production = true;
+  hash = "sha256-5wmXBLO6wmlBRu0FWDGMzFipRSARyK2LED1BR0Vwnt0=";
+  webVersion = "7.1.4";
+  webHash = "sha256-Wg4VGweWBiTRGDRIbe4spFQB1MEC25zXZBAIa4+YttY=";
+  webPnpmDepsHash = "sha256-YEdZ5B11I6U140qam7e1TMOacRqUeINhr/TI13ddAa0=";
+  idpWebPnpmDepsHash = "sha256-pQ01vBvC29B5oxDWtt7anI5QtFbvQFFBVamQtA2WTNo=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c22f3dc78d56..6fff5dfc1f3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7302,6 +7302,8 @@ with pkgs;
 
   nsdiff = perlPackages.nsdiff;
 
+  opencloud-production = callPackage ../by-name/op/opencloud/production.nix { };
+
   openresty = callPackage ../servers/http/openresty {
     zlib-ng = zlib;
     withPerl = false;
