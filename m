From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] format
Date: Mon, 21 Jul 2025 15:16:28 +0000
Message-ID: <427176.patch.2b4cdabe6716@nixpkgs.nixlore.dev>
In-Reply-To: <427176@nixpkgs.nixlore.dev>
References: <427176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427176/commits/2b4cdabe6716b830c3759e09167ba821ebe92a8f
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/me/mealie/mealie-frontend.nix |   6 +-
 pkgs/by-name/me/mealie/package.nix         | 231 +++++++++++----------
 2 files changed, 120 insertions(+), 117 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index 885f7c4eb0d9..8fc766756e99 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -9,9 +9,11 @@ src: version:
   fixup-yarn-lock,
   stdenv,
   yarn,
-}: let
+}:
+let
   nodejs = nodePackages_latest.nodejs;
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   name = "mealie-frontend";
   inherit version;
   src = "${src}/frontend";
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 7dfb672abb12..271e700f3cfb 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -23,123 +23,124 @@ let
 
   pythonpkgs = python3Packages;
   python = pythonpkgs.python;
-in pythonpkgs.buildPythonApplication rec {
-    pname = "mealie";
-    inherit version src;
-    pyproject = true;
-
-    build-system = with pythonpkgs; [ poetry-core ];
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    dontWrapPythonPrograms = true;
-
-    pythonRelaxDeps = true;
-
-    dependencies = with pythonpkgs; [
-      aiofiles
-      alembic
-      aniso8601
-      appdirs
-      apprise
-      authlib
-      bcrypt
-      fastapi
-      html2text
-      httpx
-      ingredient-parser-nlp
-      itsdangerous
-      jinja2
-      lxml
-      openai
-      orjson
-      paho-mqtt
-      pillow-heif
-      psycopg2
-      pydantic-settings
-      pyhumps
-      pyjwt
-      python-dateutil
-      python-dotenv
-      python-ldap
-      python-multipart
-      python-slugify
-      pyyaml
-      rapidfuzz
-      recipe-scrapers
-      sqlalchemy
-      tzdata
-      uvicorn
-    ];
-
-    postPatch = ''
-      rm -rf dev # Do not need dev scripts & code
-
-      substituteInPlace mealie/__init__.py \
-        --replace-fail '__version__ = ' '__version__ = "v${version}" #'
-    '';
-
-    postInstall =
-      let
-        start_script = writeShellScript "start-mealie" ''
-          ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
-        '';
-        init_db = writeShellScript "init-mealie-db" ''
-          ${python.interpreter} $OUT/${python.sitePackages}/mealie/db/init_db.py
-        '';
-      in
-      ''
-        mkdir -p $out/bin $out/libexec
-        rm -f $out/bin/*
-
-        makeWrapper ${start_script} $out/bin/mealie \
-          --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
-          --set STATIC_FILES "${frontend}"
-
-        makeWrapper ${init_db} $out/libexec/init_db \
-          --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
-          --set OUT "$out"
+in
+pythonpkgs.buildPythonApplication rec {
+  pname = "mealie";
+  inherit version src;
+  pyproject = true;
+
+  build-system = with pythonpkgs; [ poetry-core ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontWrapPythonPrograms = true;
+
+  pythonRelaxDeps = true;
+
+  dependencies = with pythonpkgs; [
+    aiofiles
+    alembic
+    aniso8601
+    appdirs
+    apprise
+    authlib
+    bcrypt
+    fastapi
+    html2text
+    httpx
+    ingredient-parser-nlp
+    itsdangerous
+    jinja2
+    lxml
+    openai
+    orjson
+    paho-mqtt
+    pillow-heif
+    psycopg2
+    pydantic-settings
+    pyhumps
+    pyjwt
+    python-dateutil
+    python-dotenv
+    python-ldap
+    python-multipart
+    python-slugify
+    pyyaml
+    rapidfuzz
+    recipe-scrapers
+    sqlalchemy
+    tzdata
+    uvicorn
+  ];
+
+  postPatch = ''
+    rm -rf dev # Do not need dev scripts & code
+
+    substituteInPlace mealie/__init__.py \
+      --replace-fail '__version__ = ' '__version__ = "v${version}" #'
+  '';
+
+  postInstall =
+    let
+      start_script = writeShellScript "start-mealie" ''
+        ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
       '';
-
-    nativeCheckInputs = with pythonpkgs; [ pytestCheckHook ];
-
-    # Needed for tests
-    preCheck = ''
-      export NLTK_DATA=${nltk-data.averaged-perceptron-tagger-eng}
+      init_db = writeShellScript "init-mealie-db" ''
+        ${python.interpreter} $OUT/${python.sitePackages}/mealie/db/init_db.py
+      '';
+    in
+    ''
+      mkdir -p $out/bin $out/libexec
+      rm -f $out/bin/*
+
+      makeWrapper ${start_script} $out/bin/mealie \
+        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
+        --set STATIC_FILES "${frontend}"
+
+      makeWrapper ${init_db} $out/libexec/init_db \
+        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
+        --set OUT "$out"
     '';
 
-    disabledTestPaths = [
-      # KeyError: 'alembic_version'
-      "tests/unit_tests/services_tests/backup_v2_tests/test_backup_v2.py"
-      "tests/unit_tests/services_tests/backup_v2_tests/test_alchemy_exporter.py"
-      # sqlite3.OperationalError: no such table
-      "tests/unit_tests/services_tests/scheduler/tasks/test_create_timeline_events.py"
-      "tests/unit_tests/test_ingredient_parser.py"
-      "tests/unit_tests/test_security.py"
-    ];
-
-    passthru = {
-      updateScript = nix-update-script { };
-      tests = {
-        inherit (nixosTests) mealie;
-      };
+  nativeCheckInputs = with pythonpkgs; [ pytestCheckHook ];
+
+  # Needed for tests
+  preCheck = ''
+    export NLTK_DATA=${nltk-data.averaged-perceptron-tagger-eng}
+  '';
+
+  disabledTestPaths = [
+    # KeyError: 'alembic_version'
+    "tests/unit_tests/services_tests/backup_v2_tests/test_backup_v2.py"
+    "tests/unit_tests/services_tests/backup_v2_tests/test_alchemy_exporter.py"
+    # sqlite3.OperationalError: no such table
+    "tests/unit_tests/services_tests/scheduler/tasks/test_create_timeline_events.py"
+    "tests/unit_tests/test_ingredient_parser.py"
+    "tests/unit_tests/test_security.py"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) mealie;
     };
+  };
 
-    meta = with lib; {
-      description = "Self hosted recipe manager and meal planner";
-      longDescription = ''
-        Mealie is a self hosted recipe manager and meal planner with a REST API and a reactive frontend
-        application built in NuxtJS for a pleasant user experience for the whole family. Easily add recipes into your
-        database by providing the URL and Mealie will automatically import the relevant data or add a family recipe with
-        the UI editor.
-      '';
-      homepage = "https://mealie.io";
-      changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.rev}";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [
-        litchipi
-        anoa
-      ];
-      mainProgram = "mealie";
-    };
-  }
+  meta = with lib; {
+    description = "Self hosted recipe manager and meal planner";
+    longDescription = ''
+      Mealie is a self hosted recipe manager and meal planner with a REST API and a reactive frontend
+      application built in NuxtJS for a pleasant user experience for the whole family. Easily add recipes into your
+      database by providing the URL and Mealie will automatically import the relevant data or add a family recipe with
+      the UI editor.
+    '';
+    homepage = "https://mealie.io";
+    changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.rev}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [
+      litchipi
+      anoa
+    ];
+    mainProgram = "mealie";
+  };
+}
