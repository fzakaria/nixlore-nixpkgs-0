From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] liberaforms: init at 4.11.2
Date: Wed, 09 Dec 2026 14:54:18 +0000
Message-ID: <599868.patch.01e8ef3caa2b@nixpkgs.nixlore.dev>
In-Reply-To: <599868@nixpkgs.nixlore.dev>
References: <599868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599868/commits/01e8ef3caa2b5d09f46102cff2306c2c2e92d27d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
(cherry picked from commit dcc83a57185f3ffb596da35f5886a3b8d6f6ec18)
---
 pkgs/by-name/li/liberaforms/cache-dir.patch   |  17 ++
 pkgs/by-name/li/liberaforms/package.nix       | 155 ++++++++++++++++++
 pkgs/by-name/li/liberaforms/sqlalchemy2.patch | 100 +++++++++++
 .../li/liberaforms/writable-brand-dir.patch   |  23 +++
 4 files changed, 295 insertions(+)
 create mode 100644 pkgs/by-name/li/liberaforms/cache-dir.patch
 create mode 100644 pkgs/by-name/li/liberaforms/package.nix
 create mode 100644 pkgs/by-name/li/liberaforms/sqlalchemy2.patch
 create mode 100644 pkgs/by-name/li/liberaforms/writable-brand-dir.patch

diff --git a/pkgs/by-name/li/liberaforms/cache-dir.patch b/pkgs/by-name/li/liberaforms/cache-dir.patch
new file mode 100644
index 000000000000..3c7d45e9dde3
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/cache-dir.patch
@@ -0,0 +1,17 @@
+# Allow Flask-Assets to write compiled static assets to CACHE_DIRECTORY.
+# Nix store paths are read-only, but Flask-Assets needs a writable dir
+# for cache/compiled assets at runtime.
+--- a/liberaforms/__init__.py
++++ b/liberaforms/__init__.py
+@@ -88,6 +88,11 @@
+ 
+     assets = AssetsEnvironment(app)
+     assets.url_expire = True
++    if os.getenv("CACHE_DIRECTORY") is not None:
++        assets.load_path = [
++            os.path.abspath(os.path.join(os.path.dirname(__file__), "static"))
++        ]
++        assets.directory = os.path.join(os.getenv("CACHE_DIRECTORY"), "static")
+     assets.register('backend_css', backend_css)
+     assets.register('frontend_css', frontend_css)
+     assets.register('landing_css', landing_css)
diff --git a/pkgs/by-name/li/liberaforms/package.nix b/pkgs/by-name/li/liberaforms/package.nix
new file mode 100644
index 000000000000..8ec94b2f1ff0
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/package.nix
@@ -0,0 +1,155 @@
+{
+  lib,
+  python3Packages,
+  fetchFromCodeberg,
+
+  makeBinaryWrapper,
+  moreutils,
+  dart-sass,
+  postgresql,
+  libxml2,
+  libxslt,
+
+  # tests
+  postgresqlTestHook,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "liberaforms";
+  version = "4.11.2";
+  pyproject = false;
+
+  src = fetchFromCodeberg {
+    owner = "LiberaForms";
+    repo = "server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ArcvChxTYZ5E0BlAFjO4RF0qnCCY4WwYFJh+/sg+3Ic=";
+  };
+
+  patches = [
+    ./cache-dir.patch
+    ./sqlalchemy2.patch
+    ./writable-brand-dir.patch
+  ];
+
+  postPatch = ''
+    sed -i liberaforms/config/config.py \
+      -e '/SQLALCHEMY_DATABASE_URI =/s|= .\+|= "postgresql+psycopg2://"|'
+
+    substituteInPlace liberaforms/config/config.py \
+      --replace-fail "UPLOADS_DIR = os.path.join(ROOT_DIR, 'uploads')" \
+                     "UPLOADS_DIR = os.getenv('UPLOADS_DIR', os.path.join(ROOT_DIR, 'uploads'))"
+
+    substituteInPlace liberaforms/commands/database.py \
+      --replace-fail "Migrate(app, db)" \
+                     "Migrate(app, db, directory=os.environ.get('MIGRATIONS_DIR', 'migrations'))"
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    bleach
+    cairosvg
+    cryptography
+    data-password-entropy
+    email-validator
+    feedgen
+    flask
+    flask-assets
+    flask-babel
+    flask-limiter
+    flask-login
+    flask-marshmallow
+    flask-migrate
+    flask-session
+    flask-sqlalchemy
+    flask-wtf
+    gunicorn
+    ldap3
+    lxml
+    markdown
+    marshmallow-sqlalchemy
+    minio
+    passlib
+    pillow
+    prometheus-client
+    psycopg2
+    pyjwt
+    pypng
+    pyqrcode
+    python-magic
+    unicodecsv
+    unidecode
+  ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    dart-sass
+    moreutils # chronic
+    postgresql
+    libxml2
+    libxslt
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/liberaforms
+    cp -r . $out/share/liberaforms
+
+    mkdir -p $out/bin
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/liberaforms \
+      --prefix PYTHONPATH : "$out/share/liberaforms:$PYTHONPATH" \
+      --add-flags '-m gunicorn liberaforms:create_app()'
+    makeWrapper ${lib.getExe python3Packages.flask} $out/bin/liberaforms-flask \
+      --prefix PYTHONPATH : "$out/share/liberaforms:$PYTHONPATH" \
+      --set MIGRATIONS_DIR "$out/share/liberaforms/migrations" \
+      --add-flags '--app liberaforms:create_app()'
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+  ]
+  ++ (with python3Packages; [
+    beautifulsoup4
+    deepdiff
+    factory-boy
+    faker
+    polib
+    pytest-dotenv
+    pytestCheckHook
+    requests
+  ]);
+
+  # Run pytest on the installed version. A running postgres database server is needed.
+  preCheck = ''
+    export LANG=C.UTF-8
+    export PGUSER=db_user
+    export postgresqlEnableTCP=1
+    pushd tests
+    cp test.ini.example test.ini
+  '';
+
+  meta = {
+    description = "Ethical form software";
+    homepage = "https://liberaforms.org";
+    donationPage = "https://opencollective.com/liberaforms";
+    downloadPage = "https://codeberg.org/LiberaForms/server/tags";
+    changelog = "https://codeberg.org/LiberaForms/server/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "liberaforms";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.all;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/li/liberaforms/sqlalchemy2.patch b/pkgs/by-name/li/liberaforms/sqlalchemy2.patch
new file mode 100644
index 000000000000..066653d72bff
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/sqlalchemy2.patch
@@ -0,0 +1,100 @@
+# Update deprecated SQLAlchemy API calls for 2.0 compatibility:
+# - db.engine.execute() -> db.session.scalar()
+# - case() syntax fix (remove square brackets)
+# - autoload=True removed (use autoload_with= instead)
+--- a/liberaforms/models/user.py
++++ b/liberaforms/models/user.py
+@@ -538,7 +538,7 @@
+         count = select(func.count()). \
+                 select_from(Answer). \
+                 where(Answer.author_id == self.id)
+-        return db.engine.execute(count).scalar()
++        return db.session.scalar(count)
+ 
+     def get_form_app_language(self, label=False, as_dict=False) -> str | dict:
+         language = self.preferences['form-app-language']
+--- a/liberaforms/views/data_display/filters.py
++++ b/liberaforms/views/data_display/filters.py
+@@ -126,11 +126,11 @@
+         self.is_public = select(
+                 Form.id.label('form_id'),
+                 case(
+-                    [(and_(
++                    (and_(
+                         Form.enabled == True,
+                         *Form.is_available__alchemy(Form.id)
+                       ), True
+-                    )],
++                    ),
+                     else_=False
+                 ).label('is_public')
+             ).select_from(FormUser) \
+@@ -162,7 +162,7 @@
+             self.is_author = select(
+                 Form.id.label('form_id'),
+                 case(
+-                    [((Form.author_id == self.user_id), True)],
++                    ((Form.author_id == self.user_id), True),
+                     else_=False
+                 ).label('is_author')
+             ).subquery()
+@@ -242,7 +242,7 @@
+                     where(FormUser.user_id == user_id)
+         else:
+             count = select(func.count()).select_from(Form)
+-        return db.engine.execute(count).scalar()
++        return db.session.scalar(count)
+ 
+     def paginate(self, page: int=0):
+         offset, limit = _get_offset_limit(page, self.get_count(self.user_id))
+@@ -309,7 +309,7 @@
+         self.is_enabled = select(
+             User.id.label('user_id'),
+             case(
+-                [(User.is_enabled__sqlalchemy(), True)],
++                (User.is_enabled__sqlalchemy(), True),
+                 else_=False
+             ).label('is_enabled')
+         ).select_from(User).subquery()
+@@ -383,7 +383,7 @@
+         count = select(func.count()).select_from(User)
+         if current_app.config['TESTING']:
+             count = count.where(not_fixtures())
+-        return db.engine.execute(count).scalar()
++        return db.session.scalar(count)
+ 
+     def paginate(self, page: int=0):
+         offset, limit = _get_offset_limit(page, self.get_count())
+--- a/migrations/versions/5055e28842d0_.py
++++ b/migrations/versions/5055e28842d0_.py
+@@ -137,8 +137,8 @@
+     if inspector.get_unique_constraints("consents"):
+         op.drop_constraint('consents_site_id_key', 'consents', type_='unique')
+ 
+-    consents_table = Table("consents", sa.MetaData(), autoload=True, autoload_with=inspector)
+-    formconsents_table = Table("form_consents", sa.MetaData(), autoload=True, autoload_with=inspector)
++    consents_table = Table("consents", sa.MetaData(), autoload_with=inspector)
++    formconsents_table = Table("form_consents", sa.MetaData(), autoload_with=inspector)
+     site = session.query(Site).first()
+     language = site.language if site else "en"
+     organization = {
+@@ -247,7 +247,7 @@
+     session.commit()
+ 
+     answers = session.query(Answer).with_entities(Answer.id, Answer.form_id, Answer.data)
+-    answers_table = Table("answers", sa.MetaData(), autoload=True, autoload_with=inspector)
++    answers_table = Table("answers", sa.MetaData(), autoload_with=inspector)
+     for answer in answers:
+         if "DPL" in answer.data.keys():
+             answer_consent = session.query(FormConsent) \
+--- a/migrations/versions/6f0e2b9e9db3_.py
++++ b/migrations/versions/6f0e2b9e9db3_.py
+@@ -210,7 +210,7 @@
+         # change contact_info column type
+         contact_info = {"enabled": True, "languages": {site.language: site.contact_info}}
+         inspector = inspect(session.connection())
+-        site_table = Table("site", sa.MetaData(), autoload=True, autoload_with=inspector)
++        site_table = Table("site", sa.MetaData(), autoload_with=inspector)
+         op.execute(site_table.update()
+                              .where(site_table.c.id == site.id)
+                              .values({'contact_info_new': contact_info}))
diff --git a/pkgs/by-name/li/liberaforms/writable-brand-dir.patch b/pkgs/by-name/li/liberaforms/writable-brand-dir.patch
new file mode 100644
index 000000000000..03791289229f
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/writable-brand-dir.patch
@@ -0,0 +1,23 @@
+# Make brand directory writable at runtime for migrations.
+# Nix store paths are read-only by default, but the brand dir
+# needs write access during setup/migrations.
+--- a/liberaforms/config/setup.py
++++ b/liberaforms/config/setup.py
+@@ -7,6 +7,7 @@ This file is part of LiberaForms.
+ 
+ import os
+ import shutil
++import stat
+ from pathlib import Path
+ 
+ def ensure_directories(app):
+@@ -22,6 +23,9 @@ def ensure_directories(app):
+             os.path.join(app.config['ASSETS_DIR'], 'brand'),
+             os.path.join(uploads_dir, app.config['BRAND_DIR'])
+         )
++        # migrations/versions/6f0e2b9e9db3_.py
++        for root, _, _ in os.walk(brand_dir):
++            os.chmod(root, os.stat(root).st_mode | stat.S_IWUSR)
+ 
+     avatar_dir = os.path.join(uploads_dir, app.config['AVATAR_DIR'])
+     if not os.path.isdir(avatar_dir):
