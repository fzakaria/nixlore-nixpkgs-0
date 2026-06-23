From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] c3nav: init at 39c3
Date: Tue, 23 Jun 2026 17:16:51 +0000
Message-ID: <534671.patch.ec0a0af8da38@nixpkgs.nixlore.dev>
In-Reply-To: <534671@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671/commits/ec0a0af8da38a92dbf104916ae149324c016aa9e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../c3/c3nav/fix-read-only-assignment.diff    |  12 ++
 pkgs/by-name/c3/c3nav/package.nix             | 134 ++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100644 pkgs/by-name/c3/c3nav/fix-read-only-assignment.diff
 create mode 100644 pkgs/by-name/c3/c3nav/package.nix

diff --git a/pkgs/by-name/c3/c3nav/fix-read-only-assignment.diff b/pkgs/by-name/c3/c3nav/fix-read-only-assignment.diff
new file mode 100644
index 000000000000..a33320beab1c
--- /dev/null
+++ b/pkgs/by-name/c3/c3nav/fix-read-only-assignment.diff
@@ -0,0 +1,12 @@
+diff --git a/src/c3nav/mapdata/utils/cache/maphistory.py b/src/c3nav/mapdata/utils/cache/maphistory.py
+index 94ba7b43..f80e0338 100644
+--- a/src/c3nav/mapdata/utils/cache/maphistory.py
++++ b/src/c3nav/mapdata/utils/cache/maphistory.py
+@@ -65,6 +65,7 @@ def simplify(self):
+         new_updates = ((i, update, (self.data == i)) for i, update in enumerate(self.updates))
+         new_updates, new_affected = zip(*((update, affected) for i, update, affected in new_updates
+                                           if i == 0 or affected.any()))
++        self.data = self.data.copy()
+         self.updates = list(new_updates)
+         for i, affected in enumerate(new_affected):
+             self.data[affected] = i
diff --git a/pkgs/by-name/c3/c3nav/package.nix b/pkgs/by-name/c3/c3nav/package.nix
new file mode 100644
index 000000000000..4770a4e547a9
--- /dev/null
+++ b/pkgs/by-name/c3/c3nav/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  fetchFromGitHub,
+  gettext,
+  python3Packages,
+}:
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      django = prev.django_6;
+    }
+  );
+
+  dependencies = with pythonPackages; [
+    # https://github.com/c3nav/c3nav/blob/39c3/docker/Dockerfile#L77-L87
+    # src/requirements/production.txt
+    django
+    django-bootstrap3
+    django-compressor
+    django-cors-headers
+    csscompressor
+    django-ninja
+    pydantic-extra-types
+    types-shapely
+    django-pydantic-field
+    django-filter
+    django-environ
+    shapely
+    pybind11
+    meshpy
+    rtree
+    celery
+    requests
+    pillow
+    qrcode
+    matplotlib
+    scipy
+    django-libsass
+    channels
+    daphne
+    pyzstd
+    pyproj
+    # src/requirements/htmlmin.txt
+    django-htmlmin
+    # src/requirements/postgres.txt
+    psycopg2
+    # src/requirements/redis.txt
+    redis
+    hiredis
+    channels-redis
+    # src/requirements/memcached.txt
+    pylibmc
+    # src/requirements/rsvg-pygobject.txt
+    pygobject3
+    pycairo
+    # src/requirements/sentry.txt
+    sentry-sdk
+    # src/requirements/metrics.txt
+    django-prometheus
+    # src/requirements/uwu.txt
+    uwuipy
+    polib
+    # src/requirements/sso.txt
+    social-auth-app-django
+    social-auth-core
+    # src/requirements/server-asgi.txt
+    starlette
+    uvicorn
+    gunicorn
+  ];
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
+  pname = "c3nav";
+  version = "39c3";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "c3nav";
+    repo = "c3nav";
+    tag = finalAttrs.version;
+    hash = "sha256-OOF635TkCUYsBQyfvo3twnyV25O3eyqs6Nd1mgSF1rg=";
+  };
+
+  patches = [
+    ./fix-read-only-assignment.diff
+  ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    (pythonPackages.python.withPackages (_: dependencies))
+  ];
+
+  inherit dependencies;
+
+  buildPhase = ''
+    pushd src
+    # https://github.com/c3nav/c3nav/blob/39c3/docker/Dockerfile#L112-L116
+    python manage.py makemessages --ignore "site-packages" -l en_UW
+    python genuwu.py
+    python manage.py compilemessages --ignore "site-packages"
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/${pythonPackages.python.sitePackages}/
+    cp -r src/c3nav $out/${pythonPackages.python.sitePackages}/c3nav
+    cp src/manage.py $out/bin/c3nav-manage
+
+    pushd $out/${pythonPackages.python.sitePackages}/c3nav
+    PYTHONPATH=$PYTHONPATH:$PWD/.. python $out/bin/c3nav-manage collectstatic -l --no-input
+    PYTHONPATH=$PYTHONPATH:$PWD/.. python $out/bin/c3nav-manage compress
+    rm -r ../data
+    popd
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit pythonPackages;
+  };
+
+  meta = {
+    description = "Indoor navigation for the Chaos Communication Congress and other events";
+    homepage = "https://c3nav.de/";
+    downloadPage = "https://github.com/c3nav/c3nav/";
+    license = lib.licenses.asl20;
+    mainProgram = "c3nav-manage";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
