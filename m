From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] listenbrainz: init at 2026-04-29.0
Date: Mon, 04 May 2026 18:25:06 +0000
Message-ID: <516595.patch.9263253dc38f@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/9263253dc38f6d875152e443b6146ee3cf4e96bf
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/listenbrainz/config-paths.patch        |  22 +++
 .../listenbrainz/listenbrainz-api-compat.py   |   6 +
 .../li/listenbrainz/listenbrainz-manage.py    |   6 +
 .../li/listenbrainz/listenbrainz-web.py       |  14 ++
 .../listenbrainz/listenbrainz-websockets.py   |   6 +
 pkgs/by-name/li/listenbrainz/package.nix      | 168 ++++++++++++++++++
 .../by-name/li/listenbrainz/static-root.patch |  13 ++
 7 files changed, 235 insertions(+)
 create mode 100644 pkgs/by-name/li/listenbrainz/config-paths.patch
 create mode 100644 pkgs/by-name/li/listenbrainz/listenbrainz-api-compat.py
 create mode 100644 pkgs/by-name/li/listenbrainz/listenbrainz-manage.py
 create mode 100644 pkgs/by-name/li/listenbrainz/listenbrainz-web.py
 create mode 100644 pkgs/by-name/li/listenbrainz/listenbrainz-websockets.py
 create mode 100644 pkgs/by-name/li/listenbrainz/package.nix
 create mode 100644 pkgs/by-name/li/listenbrainz/static-root.patch

diff --git a/pkgs/by-name/li/listenbrainz/config-paths.patch b/pkgs/by-name/li/listenbrainz/config-paths.patch
new file mode 100644
index 000000000000..82dd16f1a3dd
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/config-paths.patch
@@ -0,0 +1,22 @@
+diff --git a/listenbrainz/webserver/__init__.py b/listenbrainz/webserver/__init__.py
+index c9319b1..e3ab1bc 100644
+--- a/listenbrainz/webserver/__init__.py
++++ b/listenbrainz/webserver/__init__.py
+@@ -55,7 +55,7 @@ meb_conn = LocalProxy(_get_meb_conn)
+ 
+ def load_config(app):
+     # Load configuration files: If we're running under a docker deployment, wait until
+-    config_file = os.path.join(os.path.dirname(os.path.realpath(__file__)), '..', 'config.py')
++    config_file = os.environ.get("LISTENBRAINZ_CONFIG_FILE", os.path.join(os.path.dirname(os.path.realpath(__file__)), '..', 'config.py'))
+     if deploy_env:
+         print("Checking if consul template generated config file exists: %s" % config_file)
+         for i in range(CONSUL_CONFIG_FILE_RETRY_COUNT):
+@@ -257,7 +257,7 @@ def create_web_app(debug=None):
+     # Static files
+     import listenbrainz.webserver.static_manager
+     static_manager.read_manifest()
+-    app.static_folder = '/static'
++    app.static_folder = os.environ.get("LISTENBRAINZ_STATIC_ROOT", "/static")
+ 
+     from listenbrainz.webserver.views.index import index_bp
+     app.register_blueprint(index_bp)
diff --git a/pkgs/by-name/li/listenbrainz/listenbrainz-api-compat.py b/pkgs/by-name/li/listenbrainz/listenbrainz-api-compat.py
new file mode 100644
index 000000000000..cf7cfcf309bf
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/listenbrainz-api-compat.py
@@ -0,0 +1,6 @@
+#!/usr/bin/env python3
+
+import runpy
+
+
+runpy.run_module("listenbrainz.api_compat", run_name="__main__")
diff --git a/pkgs/by-name/li/listenbrainz/listenbrainz-manage.py b/pkgs/by-name/li/listenbrainz/listenbrainz-manage.py
new file mode 100644
index 000000000000..4b0791922628
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/listenbrainz-manage.py
@@ -0,0 +1,6 @@
+#!/usr/bin/env python3
+
+import runpy
+
+
+runpy.run_module("manage", run_name="__main__")
diff --git a/pkgs/by-name/li/listenbrainz/listenbrainz-web.py b/pkgs/by-name/li/listenbrainz/listenbrainz-web.py
new file mode 100644
index 000000000000..468aaa8738cc
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/listenbrainz-web.py
@@ -0,0 +1,14 @@
+#!/usr/bin/env python3
+
+import os
+import sys
+
+from flask.cli import main
+
+
+os.environ.setdefault("FLASK_APP", "listenbrainz.webserver:create_web_app()")
+
+if len(sys.argv) == 1:
+    sys.argv.extend(["run", "--host", "127.0.0.1", "--port", "8100"])
+
+main()
diff --git a/pkgs/by-name/li/listenbrainz/listenbrainz-websockets.py b/pkgs/by-name/li/listenbrainz/listenbrainz-websockets.py
new file mode 100644
index 000000000000..cd02802c4d21
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/listenbrainz-websockets.py
@@ -0,0 +1,6 @@
+#!/usr/bin/env python3
+
+import runpy
+
+
+runpy.run_module("run_websockets", run_name="__main__")
diff --git a/pkgs/by-name/li/listenbrainz/package.nix b/pkgs/by-name/li/listenbrainz/package.nix
new file mode 100644
index 000000000000..9fcc536bb02e
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/package.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  uwsgi,
+}:
+
+let
+  python3Packages = python3.pkgs;
+  mbdataCompat = python3Packages.mbdata.overridePythonAttrs (_: {
+    version = "29.0.0";
+
+    src = fetchFromGitHub {
+      owner = "metabrainz";
+      repo = "mbdata";
+      tag = "v29.0.0";
+      hash = "sha256-Fxec97dRLu0roz1DtyH2QAMYD672B4UA++QfGS9dyMM=";
+    };
+  });
+  brainzutilsCompat = python3Packages.brainzutils.overridePythonAttrs (old: {
+    dependencies = map (
+      # Use mbdata compat here too
+      dependency: if dependency == python3Packages.mbdata then mbdataCompat else dependency
+    ) old.dependencies;
+  });
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "listenbrainz";
+  version = "2026-04-29.0";
+  pyproject = false;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "listenbrainz-server";
+    tag = "v-${finalAttrs.version}";
+    hash = "sha256-GEJuqaLdOiUH7AR2GqpIcayGsllSAavOCUP/igGc8PQ=";
+  };
+
+  patches = [
+    ./config-paths.patch
+    ./static-root.patch
+  ];
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-dLw3kKv1UZexwgooWJ5TYidiGbNovk9C/WTkSZ26exs=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  makeWrapperArgs = [
+    "--set-default"
+    "LISTENBRAINZ_CONFIG_FILE"
+    "${placeholder "out"}/share/listenbrainz/config.py.sample"
+    "--set-default"
+    "LISTENBRAINZ_STATIC_ROOT"
+    "${placeholder "out"}/share/listenbrainz/static"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      beautifulsoup4
+      bleach
+      brainzutilsCompat
+      click
+      cryptography
+      datasethoster
+      feedgen
+      flask
+      flask-admin
+      flask-debugtoolbar
+      flask-htmx
+      flask-login
+      flask-socketio
+      flask-sqlalchemy
+      flask-wtf
+      gevent
+      gevent-websocket
+      ijson
+      internetarchive
+      itsdangerous
+      jinja2
+      jsonschema
+      kombu
+      levenshtein
+      markupsafe
+      mbdataCompat
+      more-itertools
+      numpy
+      orjson
+      packaging
+      pandas
+      psycopg2-binary
+      pyarrow
+      pycountry
+      pydantic_1
+      pyjwt
+      python-dateutil
+      redis
+      requests
+      requests-oauthlib
+      sentry-sdk
+      spotipy
+      sqlalchemy
+      timeago
+      troi
+      typesense
+      unidecode
+      urllib3
+      wtforms
+      xmltodict
+      yattag
+    ]
+    ++ [ uwsgi ];
+
+  buildPhase = ''
+    runHook preBuild
+    npm run build:prod
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    sitePackages="$out/${python3Packages.python.sitePackages}"
+    appRoot="$out/share/listenbrainz"
+    staticRoot="$appRoot/static"
+
+    mkdir -p "$sitePackages" "$appRoot" "$staticRoot" "$out/bin"
+
+    cp -r listenbrainz listenbrainz_spark data manage.py run_websockets.py "$sitePackages/"
+    install -Dm644 listenbrainz/config.py.sample "$sitePackages/listenbrainz/config.py"
+    cp -r admin docs mbid_mapping "$appRoot/"
+    install -Dm644 listenbrainz/config.py.sample "$appRoot/config.py.sample"
+
+    cp -r frontend/dist frontend/fonts frontend/img frontend/sound "$staticRoot/"
+    install -Dm644 frontend/robots.txt "$staticRoot/robots.txt"
+    install -Dm644 frontend/favicon.ico "$staticRoot/favicon.ico"
+
+    install -Dm755 ${./listenbrainz-web.py} "$out/bin/listenbrainz-web"
+    install -Dm755 ${./listenbrainz-api-compat.py} "$out/bin/listenbrainz-api-compat"
+    install -Dm755 ${./listenbrainz-websockets.py} "$out/bin/listenbrainz-websockets"
+    install -Dm755 ${./listenbrainz-manage.py} "$out/bin/listenbrainz-manage"
+
+    runHook postInstall
+  '';
+
+  pythonImportsCheck = [ "listenbrainz" ];
+
+  meta = {
+    description = "Open source music listening tracker and web service";
+    downloadPage = "https://github.com/metabrainz/listenbrainz-server/releases";
+    homepage = "https://listenbrainz.org";
+    changelog = "https://github.com/metabrainz/listenbrainz-server/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "listenbrainz-web";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/li/listenbrainz/static-root.patch b/pkgs/by-name/li/listenbrainz/static-root.patch
new file mode 100644
index 000000000000..87e214ecf421
--- /dev/null
+++ b/pkgs/by-name/li/listenbrainz/static-root.patch
@@ -0,0 +1,13 @@
+diff --git a/listenbrainz/webserver/static_manager.py b/listenbrainz/webserver/static_manager.py
+index 319dab3..d8e212b 100644
+--- a/listenbrainz/webserver/static_manager.py
++++ b/listenbrainz/webserver/static_manager.py
+@@ -3,7 +3,7 @@ import json
+ import time
+ from flask import current_app
+ 
+-MANIFEST_PATH = os.path.join("/", "static", "dist", "manifest.json")
++MANIFEST_PATH = os.path.join(os.environ.get("LISTENBRAINZ_STATIC_ROOT", "/static"), "dist", "manifest.json")
+ 
+ manifest_content = {}
+ last_reload_time = 0
