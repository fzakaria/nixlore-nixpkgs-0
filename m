From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dispatcharr: init at 0.34.1
Date: Thu, 26 Nov 2026 11:16:48 +0000
Message-ID: <593574.patch.cd969a8935c2@nixpkgs.nixlore.dev>
In-Reply-To: <593574@nixpkgs.nixlore.dev>
References: <593574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593574/commits/cd969a8935c297ad48fab62b557cd3a58604c191
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dispatcharr/frontend.nix      |  36 +++++
 pkgs/by-name/di/dispatcharr/package.nix       | 151 ++++++++++++++++++
 .../django-db-geventpool/default.nix          |  35 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 224 insertions(+)
 create mode 100644 pkgs/by-name/di/dispatcharr/frontend.nix
 create mode 100644 pkgs/by-name/di/dispatcharr/package.nix
 create mode 100644 pkgs/development/python-modules/django-db-geventpool/default.nix

diff --git a/pkgs/by-name/di/dispatcharr/frontend.nix b/pkgs/by-name/di/dispatcharr/frontend.nix
new file mode 100644
index 000000000000..7c8885404686
--- /dev/null
+++ b/pkgs/by-name/di/dispatcharr/frontend.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  src,
+  version,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "dispatcharr-frontend";
+  inherit src version;
+
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/frontend";
+
+  npmDepsHash = "sha256-yQqG1zEJSz9Dz07HSyzL3vf2aDCbXYdX6vaX2lgLVrw=";
+  npmDepsFetcherVersion = 2;
+  # webworkify-webpack (via mpegts.js) is a git dependency without a lockfile.
+  forceGitDeps = true;
+  # npm's git-dep prepare step reads these from the environment, which __structuredAttrs doesn't export.
+  postPatch = "export forceGitDeps stdenv";
+  makeCacheWritable = true;
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web frontend for Dispatcharr";
+    homepage = "https://github.com/Dispatcharr/Dispatcharr";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mistyttm ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
new file mode 100644
index 000000000000..404ae69587cf
--- /dev/null
+++ b/pkgs/by-name/di/dispatcharr/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  python3,
+  uwsgi,
+  ffmpeg,
+  streamlink,
+  vlc,
+  nix-update-script,
+  # sentence-transformers pulls in torch (~1 GiB); without it EPG auto-matching
+  # falls back to fuzzy matching only.
+  withMachineLearning ? false,
+}:
+let
+  python = python3;
+
+  # Upstream serves WSGI from uWSGI with gevent; nixpkgs doesn't build that plugin.
+  uwsgi' =
+    (uwsgi.override {
+      plugins = [ "python3" ];
+      python3 = python;
+    }).overrideAttrs
+      (old: {
+        postBuild = (old.postBuild or "") + ''
+          python3 uwsgiconfig.py --plugin plugins/gevent nixos gevent
+        '';
+      });
+
+  # Only `cvlc` is used; skip the Qt GUI.
+  vlc-headless = vlc.override {
+    withQt5 = false;
+    skins2Support = false;
+  };
+in
+python.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "dispatcharr";
+  version = "0.34.1";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Dispatcharr";
+    repo = "Dispatcharr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hOAzNLMFHAI2HSRZ5q2ogoc+FkAK4s1kYKjuV1NUd+0=";
+  };
+
+  postPatch = ''
+    substituteInPlace dispatcharr/settings.py \
+      --replace-fail 'MEDIA_ROOT = BASE_DIR / "media"' \
+                     'MEDIA_ROOT = Path(os.environ.get("DISPATCHARR_MEDIA_ROOT", "/data/media"))'
+    substituteInPlace apps/channels/tasks.py \
+      --replace-fail '"/app/docker/comskip.ini"' "\"$out/share/dispatcharr/docker/comskip.ini\""
+  '';
+
+  dependencies =
+    with python.pkgs;
+    [
+      celery
+      channels
+      channels-redis
+      daphne
+      django
+      django-celery-beat
+      django-cors-headers
+      django-db-geventpool
+      django-filter
+      django-redis
+      djangorestframework
+      djangorestframework-simplejwt
+      drf-spectacular
+      gevent
+      lxml
+      m3u8
+      packaging
+      pillow
+      psutil
+      psycopg
+      pytz
+      rapidfuzz
+      redis
+      regex
+      requests
+      tzlocal
+      yt-dlp
+    ]
+    ++ celery.optional-dependencies.redis
+    ++ psycopg.optional-dependencies.c
+    ++ lib.optional withMachineLearning sentence-transformers;
+
+  env.DJANGO_SECRET_KEY = "build-only";
+
+  buildPhase = ''
+    runHook preBuild
+    cp -r ${finalAttrs.passthru.frontend} frontend/dist
+    python manage.py collectstatic --noinput
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    app=$out/share/dispatcharr
+    mkdir -p $app/docker $app/frontend
+    cp -r apps core dispatcharr scripts static fixtures.json manage.py version.py $app/
+    cp -r frontend/dist $app/frontend/
+    cp docker/comskip.ini $app/docker/
+    install -Dm755 manage.py $out/bin/dispatcharr-manage
+
+    runHook postInstall
+  '';
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${placeholder "out"}/share/dispatcharr"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath finalAttrs.passthru.runtimeDeps)
+  ];
+
+  passthru = {
+    inherit python;
+    uwsgi = uwsgi';
+    runtimeDeps = [
+      ffmpeg
+      streamlink
+      vlc-headless
+    ];
+    pythonPath = "${python.pkgs.makePythonPath finalAttrs.propagatedBuildInputs}:${finalAttrs.finalPackage}/share/dispatcharr";
+    frontend = callPackage ./frontend.nix { inherit (finalAttrs) src version; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "IPTV stream and EPG management service";
+    homepage = "https://github.com/Dispatcharr/Dispatcharr";
+    changelog = "https://github.com/Dispatcharr/Dispatcharr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mistyttm ];
+    platforms = lib.platforms.all;
+    mainProgram = "dispatcharr-manage";
+  };
+})
diff --git a/pkgs/development/python-modules/django-db-geventpool/default.nix b/pkgs/development/python-modules/django-db-geventpool/default.nix
new file mode 100644
index 000000000000..71949f043cd1
--- /dev/null
+++ b/pkgs/development/python-modules/django-db-geventpool/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  django,
+  nix-update-script,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-db-geventpool";
+  version = "4.0.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "django_db_geventpool";
+    inherit (finalAttrs) version;
+    hash = "sha256-jqEA5IFRUnL3bHf03zuzQBzoOMl1SXgtDTD6+ZDQy/Q=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ django ];
+
+  pythonImportsCheck = [ "django_db_geventpool" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Django database backend with gevent-aware connection pooling";
+    homepage = "https://github.com/jneight/django-db-geventpool";
+    changelog = "https://github.com/jneight/django-db-geventpool/blob/master/CHANGES.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mistyttm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4928f37a0e08..9e678cbf8096 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4727,6 +4727,8 @@ self: super: with self; {
 
   django-currentuser = callPackage ../development/python-modules/django-currentuser { };
 
+  django-db-geventpool = callPackage ../development/python-modules/django-db-geventpool { };
+
   django-dbbackup = callPackage ../development/python-modules/django-dbbackup { };
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
