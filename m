From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yamtrack: init at 0.26.3
Date: Wed, 18 Mar 2026 15:08:35 +0000
Message-ID: <501051.patch.74b68d4ab2bb@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051/commits/74b68d4ab2bb010fe3e040f907999af564946dde
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamtrack/package.nix | 130 +++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ya/yamtrack/package.nix

diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
new file mode 100644
index 000000000000..335bc886966f
--- /dev/null
+++ b/pkgs/by-name/ya/yamtrack/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenvNoCC,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+let
+  python = python3.withPackages (
+    ps:
+    with ps;
+    [
+      # https://github.com/FuzzyGrim/Yamtrack/blob/v0.26.1/pyproject.toml
+      aiohttp
+      apprise
+      beautifulsoup4
+      celery
+      croniter
+      defusedxml
+      django
+      django-allauth
+      django-celery-beat
+      django-celery-results
+      django-debug-toolbar
+      django-health-check
+      django-model-utils
+      django-redis
+      django-select2
+      django-simple-history
+      django-widget-tweaks
+      gunicorn
+      icalendar
+      pillow
+      psycopg
+      python-decouple
+      redis
+      requests
+      requests-ratelimiter
+      unidecode
+    ]
+    ++ django-allauth.optional-dependencies.socialaccount
+    ++ django-health-check.optional-dependencies.celery
+    ++ django-health-check.optional-dependencies.redis
+    ++ psycopg.optional-dependencies.c
+    ++ psycopg.optional-dependencies.pool
+    ++ redis.optional-dependencies.hiredis
+  );
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "yamtrack";
+  version = "0.26.3";
+  src = fetchFromGitHub {
+    owner = "FuzzyGrim";
+    repo = "Yamtrack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-laDjja0JOWByZCl6/oRonmSLK3i56gjsrKleQA5b9ec=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    python
+    makeWrapper
+  ];
+  buildInputs = [ python ];
+
+  postPatch = ''
+    # Yamtrack assumes the database file location (if sqlite is used) is relative to the application.
+    # Since this is located in the read-only nix store, allow setting it via an environment variable.
+    substituteInPlace src/config/settings.py \
+      --replace-fail 'BASE_DIR / "db" / "db.sqlite3"' 'config("DB_FILE")'
+    # Yamtrack doesn't allow configuring the port, which is fine in a docker container but problematic outside.
+    substituteInPlace src/config/gunicorn.py \
+      --replace-fail 'bind = "localhost:8001"' $'import decouple\nbind = "localhost:" + decouple.config("PORT", default="8001")'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    cd src
+    DB_FILE="" python manage.py collectstatic --noinput
+
+    runHook postBuild
+  '';
+
+  installPhase =
+    let
+      makeWrapper = name: executable: args: ''
+        makeWrapper ${executable} $out/bin/${name} \
+          --chdir $out/lib/yamtrack \
+          --set-default VERSION "v${finalAttrs.version} (nixpkgs)" \
+          --add-flags "${args}"
+      '';
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/lib
+      cp -r . $out/lib/yamtrack
+
+      mkdir -p $out/bin
+      ln -s $out/lib/yamtrack/manage.py $out/bin/yamtrack-manage
+
+      ${makeWrapper "yamtrack-migrate" python.interpreter "manage.py migrate --noinput"}
+      ${makeWrapper "yamtrack" (lib.getExe' python "gunicorn")
+        "--config python:config.gunicorn config.wsgi:application"
+      }
+      ${makeWrapper "yamtrack-celery" (lib.getExe' python "celery")
+        "--app config worker --without-mingle --without-gossip"
+      }
+      ${makeWrapper "yamtrack-celery-beat" (lib.getExe' python "celery") "--app config beat"}
+
+      runHook postInstall
+    '';
+
+  passthru = {
+    inherit python;
+    staticFiles = "${finalAttrs.finalPackage}/lib/yamtrack/staticfiles";
+  };
+
+  meta = {
+    description = "Self hosted media tracker";
+    mainProgram = "yamtrack";
+    homepage = "https://github.com/FuzzyGrim/Yamtrack";
+    changelog = "https://github.com/FuzzyGrim/Yamtrack/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ agpl3Only ];
+    maintainers = with lib.maintainers; [ dav-wolff ];
+  };
+})
