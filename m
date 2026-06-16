From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] liberaforms: init at 4.9.2
Date: Tue, 16 Jun 2026 18:07:52 +0000
Message-ID: <532395.patch.9f1db72eb26b@nixpkgs.nixlore.dev>
In-Reply-To: <532395@nixpkgs.nixlore.dev>
References: <532395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532395/commits/9f1db72eb26bfff5eab50edc681d2f04b8b7a3e2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberaforms/cache-dir.patch   |  14 ++
 pkgs/by-name/li/liberaforms/package.nix       | 125 ++++++++++++++++++
 pkgs/by-name/li/liberaforms/sqlalchemy2.patch |  96 ++++++++++++++
 .../li/liberaforms/writable-brand-dir.patch   |  20 +++
 4 files changed, 255 insertions(+)
 create mode 100644 pkgs/by-name/li/liberaforms/cache-dir.patch
 create mode 100644 pkgs/by-name/li/liberaforms/package.nix
 create mode 100644 pkgs/by-name/li/liberaforms/sqlalchemy2.patch
 create mode 100644 pkgs/by-name/li/liberaforms/writable-brand-dir.patch

diff --git a/pkgs/by-name/li/liberaforms/cache-dir.patch b/pkgs/by-name/li/liberaforms/cache-dir.patch
new file mode 100644
index 000000000000..13824d54c970
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/cache-dir.patch
@@ -0,0 +1,14 @@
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
index 000000000000..cb3969a30c4d
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  fetchFromCodeberg,
+  makeBinaryWrapper,
+  postgresql,
+  postgresqlTestHook,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "liberaforms";
+  version = "4.9.2";
+  pyproject = false;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "LiberaForms";
+    repo = "server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nhZvaoJ+qlvtohqE2K8wj6/UHMc9o/tuoNpeq++DzZ8=";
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
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dependencies = [
+    python3Packages.bleach
+    python3Packages.cairosvg
+    python3Packages.cryptography
+    python3Packages.email-validator
+    python3Packages.feedgen
+    python3Packages.flask
+    python3Packages.flask-assets
+    python3Packages.flask-babel
+    python3Packages.flask-limiter
+    python3Packages.flask-login
+    python3Packages.flask-marshmallow
+    python3Packages.flask-migrate
+    python3Packages.flask-session
+    python3Packages.flask-sqlalchemy
+    python3Packages.flask-wtf
+    python3Packages.gunicorn
+    python3Packages.ldap3
+    python3Packages.lxml
+    python3Packages.markdown
+    python3Packages.marshmallow-sqlalchemy
+    python3Packages.minio
+    python3Packages.passlib
+    python3Packages.password-entropy
+    python3Packages.pillow
+    python3Packages.prometheus-client
+    python3Packages.psycopg2
+    python3Packages.pyjwt
+    python3Packages.pypng
+    python3Packages.pyqrcode
+    python3Packages.python-magic
+    python3Packages.unicodecsv
+    python3Packages.unidecode
+  ];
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
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    python3Packages.beautifulsoup4
+    python3Packages.deepdiff
+    python3Packages.factory-boy
+    python3Packages.faker
+    python3Packages.polib
+    python3Packages.pytestCheckHook
+    python3Packages.pytest-dotenv
+    python3Packages.requests
+  ];
+
+  preCheck = ''
+    cd tests
+    cp test.ini.example test.ini
+  '';
+
+  meta = {
+    description = "Ethical form software";
+    homepage = "https://liberaforms.org";
+    donationPage = "https://opencollective.com/liberaforms";
+    downloadPage = "https://codeberg.org/LiberaForms/server/tags";
+    changelog = "https://codeberg.org/LiberaForms/server/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ prince213 ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "liberaforms";
+  };
+})
diff --git a/pkgs/by-name/li/liberaforms/sqlalchemy2.patch b/pkgs/by-name/li/liberaforms/sqlalchemy2.patch
new file mode 100644
index 000000000000..3a57ac3eccc6
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/sqlalchemy2.patch
@@ -0,0 +1,96 @@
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
index 000000000000..7680a5fe78d8
--- /dev/null
+++ b/pkgs/by-name/li/liberaforms/writable-brand-dir.patch
@@ -0,0 +1,20 @@
+--- a/liberaforms/config/setup.py
++++ b/liberaforms/config/setup.py
+@@ -7,6 +7,7 @@
+ 
+ import os
+ import shutil
++import stat
+ from pathlib import Path
+ 
+ def ensure_directories(app):
+@@ -20,6 +21,9 @@
+     if not os.path.isdir(brand_dir):
+         shutil.copytree(os.path.join(app.config['ASSETS_DIR'], 'brand'),
+                         os.path.join(uploads_dir, app.config['BRAND_DIR']))
++        # migrations/versions/6f0e2b9e9db3_.py
++        for root, _, _ in os.walk(brand_dir):
++            os.chmod(root, os.stat(root).st_mode | stat.S_IWUSR)
+ 
+     avatar_dir = os.path.join(uploads_dir, app.config['AVATAR_DIR'])
+     if not os.path.isdir(avatar_dir):
