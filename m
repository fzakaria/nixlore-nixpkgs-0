From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] euro-office-documentserver: init at 9.3.7-1
Date: Mon, 30 Mar 2026 09:04:36 +0000
Message-ID: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
In-Reply-To: <504934@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934/commits/10b7e08b15309a5f422584b5e752827ad0e81371
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eu/euro-office-documentserver/common.nix  |  21 ++
 .../euro-office-documentserver/docservice.nix |  33 +++
 .../fileconverter.nix                         |  26 +++
 .../eu/euro-office-documentserver/package.nix | 200 ++++++++++++++++++
 .../x2t-with-fonts-and-themes.nix             |  80 +++++++
 .../on/onlyoffice-documentserver/package.nix  |   2 +
 6 files changed, 362 insertions(+)
 create mode 100644 pkgs/by-name/eu/euro-office-documentserver/common.nix
 create mode 100644 pkgs/by-name/eu/euro-office-documentserver/docservice.nix
 create mode 100644 pkgs/by-name/eu/euro-office-documentserver/fileconverter.nix
 create mode 100644 pkgs/by-name/eu/euro-office-documentserver/package.nix
 create mode 100644 pkgs/by-name/eu/euro-office-documentserver/x2t-with-fonts-and-themes.nix

diff --git a/pkgs/by-name/eu/euro-office-documentserver/common.nix b/pkgs/by-name/eu/euro-office-documentserver/common.nix
new file mode 100644
index 000000000000..60c725ee3cf3
--- /dev/null
+++ b/pkgs/by-name/eu/euro-office-documentserver/common.nix
@@ -0,0 +1,21 @@
+{
+  buildNpmPackage,
+
+  version,
+  server-src,
+}:
+
+buildNpmPackage (finalAttrs: {
+  name = "euro-office-server-Common";
+  src = server-src;
+  sourceRoot = "${finalAttrs.src.name}/Common";
+  npmDepsHash = "sha256-zFGqDtnNFzXCwp6uvK04GDMRG6BATv6ti3Wi8ikLjBU=";
+  dontNpmBuild = true;
+  postPatch = ''
+    # https://github.com/ONLYOFFICE/build_tools/blob/ef8153c053bed41909ceb0762b124f8fe7faa0a7/scripts/build_server.py#L34
+    sed -e "s/^const buildVersion = '[0-9.]*'/const buildVersion = '${version}'/" -i sources/commondefines.js
+  '';
+  postInstall = ''
+    ln -s $out/lib/node_modules/common $out/lib/node_modules/Common
+  '';
+})
diff --git a/pkgs/by-name/eu/euro-office-documentserver/docservice.nix b/pkgs/by-name/eu/euro-office-documentserver/docservice.nix
new file mode 100644
index 000000000000..a38216d5b794
--- /dev/null
+++ b/pkgs/by-name/eu/euro-office-documentserver/docservice.nix
@@ -0,0 +1,33 @@
+{
+  buildNpmPackage,
+  pkg-config,
+  vips,
+
+  version,
+  server-src,
+  common,
+}:
+
+buildNpmPackage (finalAttrs: {
+  name = "euro-office-server-DocService";
+  src = server-src;
+  sourceRoot = "${finalAttrs.src.name}/DocService";
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    vips.dev
+  ];
+  npmDepsHash = "sha256-EKrMv1AIbdgMbXvZrqdSWP1j+s8UhEsXFdPTcJyCl1w=";
+  npmFlags = [ "--loglevel=verbose" ];
+  dontNpmBuild = true;
+  meta.mainProgram = "docservice";
+  postInstall = ''
+    # it would be neater if this were a 'ln -s', but this is not possible
+    # because common/sources/notificationService.js has a circular dependency
+    # back on DocService
+    # Upstream issue: https://github.com/Euro-Office/server/pull/17
+    cp -r ${common}/lib/node_modules/common $out/lib/node_modules/Common
+    ln -s $out/lib/node_modules/coauthoring $out/lib/node_modules/DocService
+  '';
+})
diff --git a/pkgs/by-name/eu/euro-office-documentserver/fileconverter.nix b/pkgs/by-name/eu/euro-office-documentserver/fileconverter.nix
new file mode 100644
index 000000000000..945947fc010b
--- /dev/null
+++ b/pkgs/by-name/eu/euro-office-documentserver/fileconverter.nix
@@ -0,0 +1,26 @@
+{
+  buildNpmPackage,
+
+  version,
+  server-src,
+  common,
+  docservice,
+}:
+
+buildNpmPackage (finalAttrs: {
+  name = "euro-office-server-FileConverter";
+  src = server-src;
+
+  sourceRoot = "${finalAttrs.src.name}/FileConverter";
+
+  npmDepsHash = "sha256-zGLZBbQYV2z0HgQKISKVhclRKbMB8RYEX13H0mB6qJw=";
+
+  dontNpmBuild = true;
+
+  meta.mainProgram = "fileconverter";
+  postInstall = ''
+    # See also https://github.com/Euro-Office/server/pull/17
+    ln -s ${common}/lib/node_modules/common $out/lib/node_modules/Common
+    ln -s ${docservice}/lib/node_modules/coauthoring $out/lib/node_modules/DocService
+  '';
+})
diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
new file mode 100644
index 000000000000..84ced485a493
--- /dev/null
+++ b/pkgs/by-name/eu/euro-office-documentserver/package.nix
@@ -0,0 +1,200 @@
+{
+  buildFHSEnv,
+  callPackage,
+  fetchFromGitHub,
+  gcc-unwrapped,
+  lib,
+  lndir,
+  nix-update,
+  nixosTests,
+  stdenvNoCC,
+  onlyoffice-documentserver,
+  writeShellScript,
+
+  extra-fonts ? [ ],
+}:
+
+let
+  version = "9.3.7-1";
+
+  # TODO: build x2t from Euro-Office/core etc. and/or move
+  # x2t-with-fonts-and-themes into its own shared package.
+  # See https://github.com/NixOS/nixpkgs/pull/504934#issuecomment-4230304870
+  x2t = onlyoffice-documentserver.x2t;
+
+  server-src = fetchFromGitHub {
+    owner = "Euro-Office";
+    repo = "server";
+    tag = "v${version}";
+    hash = "sha256-MCF9MlvDLPxBKD3Qqx8zXKYVNQzbX/9kF82d01wggio=";
+  };
+
+  # These are required but not included in the submodules for some reason.
+  # https://github.com/ONLYOFFICE/server/blob/34adaeeb4cc1e032a5cf188924880a25546dc67c/Makefile#L81-L83
+  document-templates-src = fetchFromGitHub {
+    owner = "Euro-Office";
+    repo = "document-templates";
+    tag = "v${version}";
+    hash = "sha256-bEWQougTiMxedYasnj7N3bsyA2NwXxQkrco5knHJ7V4=";
+  };
+  document-formats-src = fetchFromGitHub {
+    owner = "Euro-Office";
+    repo = "document-formats";
+    tag = "v${version}";
+    hash = "sha256-8q+raWUoKHjY8yhME/wW6Hhg6jU3IHjGwiByhlm8tj4=";
+  };
+
+  common = callPackage ./common.nix { inherit version server-src; };
+  docservice = callPackage ./docservice.nix { inherit version server-src common; };
+  fileconverter = callPackage ./fileconverter.nix {
+    inherit
+      version
+      server-src
+      common
+      docservice
+      ;
+  };
+  x2t-with-fonts-and-themes = callPackage ./x2t-with-fonts-and-themes.nix {
+    inherit x2t extra-fonts;
+  };
+in
+# var/www/onlyoffice/documentserver/server/DocService/docservice
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "euro-office-documentserver";
+  version = version;
+
+  src = fetchFromGitHub {
+    owner = "Euro-Office";
+    repo = "document-server-package";
+    tag = "v${version}";
+    hash = "sha256-syrS6xXPw1q6lzyuPEO1TE8d0LIB1y9XEH01fR/6ASQ=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Upstream Makefile wont work on here
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    lndir
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/etc/onlyoffice/documentserver/log4js
+    cp ${server-src}/Common/config/default.json $out/etc/onlyoffice/documentserver
+    cp ${server-src}/Common/config/production-linux.json $out/etc/onlyoffice/documentserver
+    cp ${server-src}/Common/config/log4js/production.json $out/etc/onlyoffice/documentserver/log4js
+
+    mkdir -p $out/var/www/onlyoffice/documentserver-example
+    # FIXME open upstream issue to support following symlinks
+    cp -r common/documentserver-example/welcome $out/var/www/onlyoffice/documentserver-example
+
+    mkdir -p $out/var/www/onlyoffice/documentserver
+    # equivalent of usr/bin/documentserver-flush-cache.sh,
+    # busts cache also when fonts collection changes
+    mkdir $out/var/www/onlyoffice/documentserver/web-apps
+    ${lib.getExe lndir} -silent ${x2t.components.web-apps} $out/var/www/onlyoffice/documentserver/web-apps
+    mv $out/var/www/onlyoffice/documentserver/web-apps/apps/api/documents/api.js{,.orig}
+    sed -e "s/{{HASH_POSTFIX}}/$(basename $out | cut -d '-' -f 1)/" $out/var/www/onlyoffice/documentserver/web-apps/apps/api/documents/api.js.orig > $out/var/www/onlyoffice/documentserver/web-apps/apps/api/documents/api.js
+
+    ln -s ${x2t-with-fonts-and-themes}/fonts $out/var/www/onlyoffice/documentserver/fonts
+
+    mkdir -p $out/var/www/onlyoffice/documentserver/sdkjs
+    ${lib.getExe lndir} -silent ${x2t.components.sdkjs} $out/var/www/onlyoffice/documentserver/sdkjs
+    ln -s ${x2t-with-fonts-and-themes}/web/AllFonts.js $out/var/www/onlyoffice/documentserver/sdkjs/common/AllFonts.js
+    ${lib.getExe lndir} -silent ${x2t-with-fonts-and-themes}/images $out/var/www/onlyoffice/documentserver/sdkjs/common/Images
+
+    # we don't currently support sdkjs plugins in NixOS
+    # https://github.com/ONLYOFFICE/build_tools/blob/master/scripts/deploy_server.py#L130
+    mkdir -p $out/var/www/onlyoffice/documentserver/sdkjs-plugins
+    echo "[]" > $out/var/www/onlyoffice/documentserver/sdkjs-plugins/plugin-list-default.json
+
+    mkdir -p $out/var/www/onlyoffice/documentserver/server/schema
+    # FIXME open upstream issue to support following symlinks
+    cp -r ${server-src}/schema/* $out/var/www/onlyoffice/documentserver/server/schema
+
+    ln -s ${document-templates-src} $out/var/www/onlyoffice/documentserver/document-templates
+    ln -s ${document-formats-src} $out/var/www/onlyoffice/documentserver/document-formats
+
+    # required for bwrap --bind
+    chmod u+w $out/var
+
+    runHook postInstall
+  '';
+
+  # stripping self extracting javascript binaries likely breaks them
+  dontStrip = true;
+
+  passthru = {
+    inherit
+      x2t-with-fonts-and-themes
+      common
+      docservice
+      fileconverter
+      server-src
+      document-templates-src
+      document-formats-src
+      ;
+
+    # nix-update only updates the main `src` by default. The auxiliary
+    # sources and the npm dependencies live in separate files, so update
+    # them explicitly.
+    updateScript = writeShellScript "euro-office-documentserver-update.sh" ''
+      set -eu
+
+      ${lib.getExe nix-update} "''${UPDATE_NIX_ATTR_PATH:-euro-office-documentserver}" \
+        --custom-dep server-src \
+        --custom-dep document-templates-src \
+        --custom-dep document-formats-src
+
+      ${lib.getExe nix-update} "''${UPDATE_NIX_ATTR_PATH:-euro-office-documentserver}" \
+        --version skip \
+        --subpackage common \
+        --subpackage docservice \
+        --subpackage fileconverter
+    '';
+
+    tests.onlyoffice = nixosTests.onlyoffice.passthru.override {
+      package = finalAttrs.finalPackage;
+    };
+    fhs = buildFHSEnv {
+      name = "euro-office-wrapper";
+
+      targetPkgs = pkgs: [
+        gcc-unwrapped.lib
+        finalAttrs.finalPackage
+        fileconverter
+      ];
+
+      extraBuildCommands = ''
+        # Both mount points must exist, services.onlyoffice.stateDir selects
+        # which one is actually bound at runtime.
+        mkdir -p $out/var/lib/onlyoffice $out/var/lib/euro-office $out/var/www
+        cp -ar ${finalAttrs.finalPackage}/var/www/* $out/var/www/
+      '';
+
+      extraBwrapArgs = [
+        # bind-try: services.onlyoffice.stateDir selects which of these exists.
+        "--bind-try var/lib/onlyoffice/ var/lib/onlyoffice/"
+        # Euro-Office upstream defaults reference var/lib/euro-office.
+        "--bind-try var/lib/euro-office/ var/lib/euro-office/"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Online office suite comprising viewers and editors";
+    longDescription = ''
+      Euro-Office Document Server is an online office suite comprising viewers and editors for texts, spreadsheets and presentations,
+      fully compatible with Office Open XML formats: .docx, .xlsx, .pptx and enabling collaborative editing in real time.
+    '';
+    homepage = "https://github.com/Euro-Office/DocumentServer";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.onny ];
+  };
+})
diff --git a/pkgs/by-name/eu/euro-office-documentserver/x2t-with-fonts-and-themes.nix b/pkgs/by-name/eu/euro-office-documentserver/x2t-with-fonts-and-themes.nix
new file mode 100644
index 000000000000..ea5110135674
--- /dev/null
+++ b/pkgs/by-name/eu/euro-office-documentserver/x2t-with-fonts-and-themes.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenvNoCC,
+
+  x2t,
+  extra-fonts ? [ ],
+}:
+
+# https://github.com/ONLYOFFICE/document-server-package/blob/master/common/documentserver/bin/documentserver-generate-allfonts.sh.m4
+stdenvNoCC.mkDerivation {
+  name = "x2t-with-fonts-and-themes";
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  nativeBuildInputs = [
+    x2t
+    x2t.components.allfontsgen
+    x2t.components.allthemesgen
+  ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{web,converter,images,fonts}
+
+    echo "Generating fonts"
+    export CUSTOM_FONTS_PATHS=${lib.concatStringsSep ":" extra-fonts}
+    ${lib.getExe' x2t.components.allfontsgen "allfontsgen"} \
+      --input=${x2t.components.core-fonts} \
+      --allfonts-web=$out/web/AllFonts.js \
+      --allfonts=$out/converter/AllFonts.js \
+      --images=$out/images \
+      --selection=$out/converter/font_selection.bin \
+      --output-web=$out/fonts \
+      --use-system=true
+
+    mkdir -p $out/bin
+    # x2t hard-codes looking for DoctRenderer.config next to the binary,
+    # so it has to live in $out/bin.
+    # Use cp instead of ln -s: the codebase uses calls that don't follow symlinks.
+    # Upstream issue: https://github.com/Euro-Office/server/pull/17
+    cp ${lib.getExe x2t} $out/bin
+    cat >$out/bin/DoctRenderer.config <<EOF
+      <Settings>
+        <file>${x2t.components.sdkjs}/common/Native/native.js</file>
+        <file>${x2t.components.sdkjs}/common/Native/jquery_native.js</file>
+        <allfonts>$out/converter/AllFonts.js</allfonts>
+        <file>${x2t.components.web-apps}/vendor/xregexp/xregexp-all-min.js</file>
+        <sdkjs>${x2t.components.sdkjs}</sdkjs>
+        <dictionaries>${x2t.components.dictionaries}</dictionaries>
+      </Settings>
+    EOF
+
+    echo "Generating presentation themes"
+    # allthemesgen creates temporary files next to sources,
+    # so copy themes to a working dir to avoid polluting the store.
+    # Use cp instead of ln -s: the codebase uses calls that don't follow symlinks.
+    mkdir working
+    cp ${x2t.components.sdkjs}/slide/themes/src/* working
+    ${lib.getExe' x2t.components.allthemesgen "allthemesgen"} \
+      --converter-dir="$out/bin" \
+      --src="working" \
+      --output="$out/images"
+    ${lib.getExe' x2t.components.allthemesgen "allthemesgen"} \
+      --converter-dir="$out/bin" \
+      --src="working" \
+      --output="$out/images" \
+      --postfix="ios" \
+      --params="280,224"
+    ${lib.getExe' x2t.components.allthemesgen "allthemesgen"} \
+      --converter-dir="$out/bin" \
+      --src="working" \
+      --output="$out/images" \
+      --postfix="android" \
+      --params="280,224"
+
+    runHook postInstall
+  '';
+
+  meta.mainProgram = "x2t";
+}
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 4e0d10416ed5..eae62ee959ab 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -75,6 +75,7 @@ let
     npmDepsHash = "sha256-xpissa3UVBdQcFcRmW33lV+NSihKuNMDvEk3JAVijhc=";
     npmFlags = [ "--loglevel=verbose" ];
     dontNpmBuild = true;
+    meta.mainProgram = "docservice";
     postInstall = ''
       # it would be neater if this were a 'ln -s', but this is not possible
       # because common/sources/notificationService.js has a circular dependency
@@ -97,6 +98,7 @@ let
 
     dontNpmBuild = true;
 
+    meta.mainProgram = "fileconverter";
     postInstall = ''
       ln -s ${common}/lib/node_modules/common $out/lib/node_modules/Common
       # it would be neater if this were a 'ln -s', but this is not possible
