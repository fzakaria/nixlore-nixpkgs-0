From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lasuite-calendars: init at unstable-2026-04-20
Date: Wed, 06 May 2026 11:14:10 +0000
Message-ID: <517277.patch.08c8ebc3991e@nixpkgs.nixlore.dev>
In-Reply-To: <517277@nixpkgs.nixlore.dev>
References: <517277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517277/commits/08c8ebc3991e2d5d3f61c512e3f001a872a41fe4
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-calendars/package.nix | 107 ++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-calendars/package.nix

diff --git a/pkgs/by-name/la/lasuite-calendars/package.nix b/pkgs/by-name/la/lasuite-calendars/package.nix
new file mode 100644
index 000000000000..f282cfcf6e3a
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-calendars/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  python3,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lasuite-calendars";
+  version = "unstable-2026-04-20";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "calendars";
+    rev = "f70d7164f827bbb050b8b810eac055b9e538645a";
+    hash = "sha256-fY6OGFq91FzVp2W4iiE1QLgguusBJExNpRGorUsSLLc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/backend";
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      brotli
+      caldav
+      dj-database-url
+      django
+      django-configurations
+      django-cors-headers
+      django-countries
+      django-debug-toolbar
+      django-dramatiq
+      django-extensions
+      django-fernet-encrypted-fields
+      django-filter
+      django-lasuite
+      django-parler
+      django-redis
+      django-timezone-field
+      djangorestframework
+      djangorestframework-api-key
+      dramatiq
+      drf-spectacular
+      drf-spectacular-sidecar
+      drf-standardized-errors
+      factory-boy
+      gunicorn
+      jsonschema
+      mozilla-django-oidc
+      nested-multipart-parser
+      pillow
+      psycopg
+      pyjwt
+      redis
+      requests
+      sentry-sdk
+      url-normalize
+      whitenoise
+    ]
+    ++ dramatiq.optional-dependencies.redis
+    ++ django-lasuite.optional-dependencies.all;
+
+  pythonRelaxDeps = true;
+
+  postBuild = ''
+    export DATA_DIR=$(pwd)/data
+    ${python3.pythonOnBuildForHost.interpreter} manage.py collectstatic --no-input --clear
+  '';
+
+  postInstall =
+    let
+      pythonPath = python3Packages.makePythonPath finalAttrs.passthru.dependencies;
+    in
+    ''
+      mkdir -p $out/{bin,share}
+
+      cp ./manage.py $out/bin/.manage.py
+      cp ./worker.py $out/bin/.worker.py
+      cp -r data/static $out/share
+      chmod +x $out/bin/{.manage,.worker}.py
+
+      makeWrapper $out/bin/.manage.py $out/bin/calendars \
+        --prefix PYTHONPATH : "${pythonPath}"
+      makeWrapper $out/bin/.worker.py $out/bin/dramatiq \
+        --prefix PYTHONPATH : "${pythonPath}:$out/${python3.sitePackages}"
+      makeWrapper ${lib.getExe python3Packages.gunicorn} $out/bin/gunicorn \
+        --prefix PYTHONPATH : "${pythonPath}:$out/${python3.sitePackages}"
+
+      mkdir -p $out/${python3.sitePackages}/core/templates
+
+      cp -r calendars/configuration $out/${python3.sitePackages}/calendars/configuration
+    '';
+
+  meta = {
+    description = "A modern, open-source calendar application for managing events and schedules";
+    homepage = "https://github.com/suitenumerique/calendars";
+    changelog = "https://github.com/suitenumerique/calendars/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      soyouzpanda
+    ];
+    platforms = lib.platforms.all;
+  };
+})
