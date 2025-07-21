From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mealie: 2.8.0 -> 3.0.1
Date: Mon, 21 Jul 2025 15:16:26 +0000
Message-ID: <427176.patch.608d1ce62b53@nixpkgs.nixlore.dev>
In-Reply-To: <427176@nixpkgs.nixlore.dev>
References: <427176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427176/commits/608d1ce62b537851c4bccb3d69200c2019524169
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/me/mealie/mealie-frontend.nix |  28 ++-
 pkgs/by-name/me/mealie/package.nix         | 237 ++++++++++-----------
 2 files changed, 133 insertions(+), 132 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index 5132f564e99a..885f7c4eb0d9 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -1,40 +1,46 @@
 src: version:
 {
   lib,
+  fetchFromGitHub,
   fetchYarnDeps,
-  nodejs_20,
+  dart,
+  dart-sass,
+  nodePackages_latest,
   fixup-yarn-lock,
   stdenv,
   yarn,
-}:
-stdenv.mkDerivation {
+}: let
+  nodejs = nodePackages_latest.nodejs;
+in stdenv.mkDerivation {
   name = "mealie-frontend";
   inherit version;
   src = "${src}/frontend";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-a2kIOQHaMzaMWId6+SSYN+SPQM2Ipa+F1ztFZgo3R6A=";
+    hash = "sha256-712mc/xksjXgnc0inthxE+ztSDl/4107oXw3vKcZD2g=";
   };
 
   nativeBuildInputs = [
     fixup-yarn-lock
-    nodejs_20
-    (yarn.override { nodejs = nodejs_20; })
+    nodejs
+    (yarn.override { inherit nodejs; })
   ];
 
   configurePhase = ''
     runHook preConfigure
 
+    sed -i 's+"@nuxt/fonts",+// NUXT FONTS DISABLED+g' nuxt.config.ts
+
     export HOME=$(mktemp -d)
     yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
     fixup-yarn-lock yarn.lock
-    # TODO: Remove --ignore-engines once upstream supports nodejs_20+
-    # https://github.com/mealie-recipes/mealie/issues/5400
-    # https://github.com/mealie-recipes/mealie/pull/5184
-    yarn install --frozen-lockfile --offline --no-progress --non-interactive --ignore-engines
+    yarn install --frozen-lockfile --offline --no-progress --non-interactive
     patchShebangs node_modules/
 
+    mkdir -p node_modules/sass-embedded/dist/lib/src/vendor/dart-sass
+    ln -s ${dart-sass}/bin/dart-sass node_modules/sass-embedded/dist/lib/src/vendor/dart-sass/sass
+
     runHook postConfigure
   '';
 
@@ -50,7 +56,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mv dist $out
+    mv .output/public $out
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 6a7897f9a79f..2c3111d2725f 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -11,139 +11,134 @@
 }:
 
 let
-  version = "2.8.0";
+  version = "3.0.1";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-0LUT7OdYoOZTdR/UXJO2eL2Afo2Y7GjBPIrjWUt205E=";
+    hash = "sha256-ev5S/JGj9lYejuKTRMbZ49qqupJpNF5Vc12VFsJPqpc=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
 
   pythonpkgs = python3Packages;
   python = pythonpkgs.python;
-in
-
-pythonpkgs.buildPythonApplication rec {
-  pname = "mealie";
-  inherit version src;
-  pyproject = true;
-
-  build-system = with pythonpkgs; [ poetry-core ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontWrapPythonPrograms = true;
-
-  pythonRelaxDeps = true;
-
-  dependencies = with pythonpkgs; [
-    aiofiles
-    alembic
-    aniso8601
-    appdirs
-    apprise
-    authlib
-    bcrypt
-    extruct
-    fastapi
-    gunicorn
-    html2text
-    httpx
-    ingredient-parser-nlp
-    itsdangerous
-    jinja2
-    lxml
-    openai
-    orjson
-    paho-mqtt
-    pillow
-    pillow-heif
-    psycopg2
-    pydantic-settings
-    pyhumps
-    pyjwt
-    python-dotenv
-    python-ldap
-    python-multipart
-    python-slugify
-    pyyaml
-    rapidfuzz
-    recipe-scrapers
-    sqlalchemy
-    tzdata
-    uvicorn
-  ];
-
-  postPatch = ''
-    rm -rf dev # Do not need dev scripts & code
-
-    substituteInPlace mealie/__init__.py \
-      --replace-fail '__version__ = ' '__version__ = "v${version}" #'
-  '';
-
-  postInstall =
-    let
-      start_script = writeShellScript "start-mealie" ''
-        ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
-      '';
-      init_db = writeShellScript "init-mealie-db" ''
-        ${python.interpreter} $OUT/${python.sitePackages}/mealie/db/init_db.py
-      '';
-    in
-    ''
-      mkdir -p $out/bin $out/libexec
-      rm -f $out/bin/*
-
-      makeWrapper ${start_script} $out/bin/mealie \
-        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
-        --set STATIC_FILES "${frontend}"
-
-      makeWrapper ${init_db} $out/libexec/init_db \
-        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
-        --set OUT "$out"
+in pythonpkgs.buildPythonApplication rec {
+    pname = "mealie";
+    inherit version src;
+    pyproject = true;
+
+    build-system = with pythonpkgs; [ poetry-core ];
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    dontWrapPythonPrograms = true;
+
+    pythonRelaxDeps = true;
+
+    dependencies = with pythonpkgs; [
+      aiofiles
+      alembic
+      aniso8601
+      appdirs
+      apprise
+      authlib
+      bcrypt
+      fastapi
+      html2text
+      httpx
+      ingredient-parser-nlp
+      itsdangerous
+      jinja2
+      lxml
+      openai
+      orjson
+      paho-mqtt
+      pillow-heif
+      pydantic-settings
+      pyhumps
+      pyjwt
+      python-dateutil
+      python-dotenv
+      python-ldap
+      python-multipart
+      python-slugify
+      pyyaml
+      rapidfuzz
+      recipe-scrapers
+      sqlalchemy
+      tzdata
+      uvicorn
+    ];
+
+    postPatch = ''
+      rm -rf dev # Do not need dev scripts & code
+
+      substituteInPlace mealie/__init__.py \
+        --replace-fail '__version__ = ' '__version__ = "v${version}" #'
     '';
 
-  nativeCheckInputs = with pythonpkgs; [ pytestCheckHook ];
-
-  # Needed for tests
-  preCheck = ''
-    export NLTK_DATA=${nltk-data.averaged-perceptron-tagger-eng}
-  '';
-
-  disabledTestPaths = [
-    # KeyError: 'alembic_version'
-    "tests/unit_tests/services_tests/backup_v2_tests/test_backup_v2.py"
-    "tests/unit_tests/services_tests/backup_v2_tests/test_alchemy_exporter.py"
-    # sqlite3.OperationalError: no such table
-    "tests/unit_tests/services_tests/scheduler/tasks/test_create_timeline_events.py"
-    "tests/unit_tests/test_ingredient_parser.py"
-    "tests/unit_tests/test_security.py"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = {
-      inherit (nixosTests) mealie;
-    };
-  };
+    postInstall =
+      let
+        start_script = writeShellScript "start-mealie" ''
+          ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
+        '';
+        init_db = writeShellScript "init-mealie-db" ''
+          ${python.interpreter} $OUT/${python.sitePackages}/mealie/db/init_db.py
+        '';
+      in
+      ''
+        mkdir -p $out/bin $out/libexec
+        rm -f $out/bin/*
+
+        makeWrapper ${start_script} $out/bin/mealie \
+          --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
+          --set STATIC_FILES "${frontend}"
+
+        makeWrapper ${init_db} $out/libexec/init_db \
+          --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
+          --set OUT "$out"
+      '';
 
-  meta = with lib; {
-    description = "Self hosted recipe manager and meal planner";
-    longDescription = ''
-      Mealie is a self hosted recipe manager and meal planner with a REST API and a reactive frontend
-      application built in NuxtJS for a pleasant user experience for the whole family. Easily add recipes into your
-      database by providing the URL and Mealie will automatically import the relevant data or add a family recipe with
-      the UI editor.
+    nativeCheckInputs = with pythonpkgs; [ pytestCheckHook ];
+
+    # Needed for tests
+    preCheck = ''
+      export NLTK_DATA=${nltk-data.averaged-perceptron-tagger-eng}
     '';
-    homepage = "https://mealie.io";
-    changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.rev}";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [
-      litchipi
-      anoa
+
+    disabledTestPaths = [
+      # KeyError: 'alembic_version'
+      "tests/unit_tests/services_tests/backup_v2_tests/test_backup_v2.py"
+      "tests/unit_tests/services_tests/backup_v2_tests/test_alchemy_exporter.py"
+      # sqlite3.OperationalError: no such table
+      "tests/unit_tests/services_tests/scheduler/tasks/test_create_timeline_events.py"
+      "tests/unit_tests/test_ingredient_parser.py"
+      "tests/unit_tests/test_security.py"
     ];
-    mainProgram = "mealie";
-  };
-}
+
+    passthru = {
+      updateScript = nix-update-script { };
+      tests = {
+        inherit (nixosTests) mealie;
+      };
+    };
+
+    meta = with lib; {
+      description = "Self hosted recipe manager and meal planner";
+      longDescription = ''
+        Mealie is a self hosted recipe manager and meal planner with a REST API and a reactive frontend
+        application built in NuxtJS for a pleasant user experience for the whole family. Easily add recipes into your
+        database by providing the URL and Mealie will automatically import the relevant data or add a family recipe with
+        the UI editor.
+      '';
+      homepage = "https://mealie.io";
+      changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.rev}";
+      license = licenses.agpl3Only;
+      maintainers = with maintainers; [
+        litchipi
+        anoa
+      ];
+      mainProgram = "mealie";
+    };
+  }
