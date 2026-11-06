From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] karrot: init at 17.4.2
Date: Fri, 06 Nov 2026 12:36:06 +0000
Message-ID: <583995.patch.ba846ba2adac@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/ba846ba2adac723b9a4a1b1675af9186c9142fcd
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ka/karrot/email-templates.nix |  64 +++++++
 pkgs/by-name/ka/karrot/frontend.nix        |  58 ++++++
 pkgs/by-name/ka/karrot/package.nix         | 194 +++++++++++++++++++++
 3 files changed, 316 insertions(+)
 create mode 100644 pkgs/by-name/ka/karrot/email-templates.nix
 create mode 100644 pkgs/by-name/ka/karrot/frontend.nix
 create mode 100644 pkgs/by-name/ka/karrot/package.nix

diff --git a/pkgs/by-name/ka/karrot/email-templates.nix b/pkgs/by-name/ka/karrot/email-templates.nix
new file mode 100644
index 000000000000..cbb57fd23038
--- /dev/null
+++ b/pkgs/by-name/ka/karrot/email-templates.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  fetchYarnDeps,
+  nodejs,
+  yarnConfigHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "karrot-email-templates";
+  version = "17.4.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "karrot";
+    repo = "karrot-backend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aCfbFBN89ToYASmxpeaKzi7+BXtyfqlPr4EmXmTYRHA=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/mjml/yarn.lock";
+    hash = "sha256-4bgN0Wm0jueYnc81Seq5sNP0vZE32JobQZnV7ffyXxw=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    yarnConfigHook
+  ];
+
+  postPatch = ''
+    cp mjml/yarn.lock yarn.lock
+    cp mjml/package.json package.json
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline --frozen-lockfile
+    node mjml/convert
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r karrot $out/
+    find $out -type f -not -name "*.html.jinja2" -delete
+    find $out -empty -type d -delete
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Compiled email templates for Karrot";
+    homepage = "https://codeberg.org/karrot/karrot-backend";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ka/karrot/frontend.nix b/pkgs/by-name/ka/karrot/frontend.nix
new file mode 100644
index 000000000000..e5f4ddbcc7a6
--- /dev/null
+++ b/pkgs/by-name/ka/karrot/frontend.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  dart-sass,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "karrot-frontend";
+  version = "17.4.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "karrot";
+    repo = "karrot-frontend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p44rZOTRji1OPZwwpgo47OYYBLW4etxM/rnx1PPkxjA=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-aQAeHK8vw2wJr1+qUzv1cWdm0ghzf0hHURVYepF2kpo=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+    dart-sass
+  ];
+
+  preBuild = ''
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist/pwa/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frontend for Karrot";
+    homepage = "https://codeberg.org/karrot/karrot-frontend";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ka/karrot/package.nix b/pkgs/by-name/ka/karrot/package.nix
new file mode 100644
index 000000000000..5d7fc0447c0f
--- /dev/null
+++ b/pkgs/by-name/ka/karrot/package.nix
@@ -0,0 +1,194 @@
+{
+  lib,
+  callPackage,
+  python3Packages,
+  fetchFromGitea,
+  nixosTests,
+  nix-update-script,
+
+  emailTemplates ? callPackage ./email-templates.nix { },
+  frontend ? callPackage ./frontend.nix { },
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "karrot";
+  version = "17.4.2";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "karrot";
+    repo = "karrot-backend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aCfbFBN89ToYASmxpeaKzi7+BXtyfqlPr4EmXmTYRHA=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  postPatch = ''
+    substituteInPlace karrot/cli.py \
+      --replace-fail 'core_settings.listen.port,' 'str(core_settings.listen.port),' \
+      --replace-fail 'os.execv(' 'os.environ["PYTHONPATH"] = os.pathsep.join(sys.path); os.execv('
+
+    substituteInPlace karrot/utils/email_trimming.py \
+      --replace-fail \
+        'return html_to_markdown.convert(html, html_to_markdown.ConversionOptions(extract_metadata=False))' \
+        'res = html_to_markdown.convert(html, html_to_markdown.ConversionOptions(extract_metadata=False)); return getattr(res, "content", res)'
+
+    cp -r ${finalAttrs.passthru.emailTemplates}/karrot/* karrot/
+
+    cat >> MANIFEST.in << 'EOF'
+    graft karrot
+    graft config
+    EOF
+
+    cat >> pyproject.toml << 'EOF'
+
+    [build-system]
+    requires = ["setuptools>=61.0"]
+    build-backend = "setuptools.build_meta"
+
+    [project]
+    name = "karrot"
+    version = "${finalAttrs.version}"
+
+    [project.scripts]
+    karrot = "karrot.cli:cli"
+
+    [tool.setuptools]
+    include-package-data = true
+
+    [tool.setuptools.packages.find]
+    include = ["karrot*", "config*"]
+    EOF
+  '';
+
+  preBuild = ''
+    export PYTHONPATH=".:$PYTHONPATH"
+    export MODE=dev
+    export SECRET_KEY=dummy
+    ${python3Packages.python.pythonOnBuildForHost.interpreter} manage.py collectstatic --no-input --clear
+    find . -type d -name __pycache__ -prune -exec rm -rf {} +
+  '';
+
+  makeWrapperArgs = [
+    "--set-default"
+    "FRONTEND_DIR"
+    "${finalAttrs.passthru.frontend}"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      aiofiles
+      argon2-cffi
+      asgiref
+      babel
+      bleach
+      bleach-allowlist
+      channels
+      channels-redis
+      click
+      cryptography
+      daphne
+      deepmerge
+      django
+      django-anymail
+      django-cors-headers
+      django-crispy-forms
+      django-dirtyfields
+      django-enumfield
+      django-extensions
+      django-filter
+      django-jinja
+      django-redis
+      django-silk
+      django-timezone-field
+      django-versatileimagefield
+      django-watchfiles
+      djangorestframework
+      djangorestframework-csv
+      drf-orjson-renderer
+      drf-pydantic
+      drf-spectacular
+      drf-spectacular-sidecar
+      email-validator
+      factory-boy
+      faker
+      fractional-indexing
+      freezegun
+      furl
+      geoip2
+      gevent
+      glom
+      gunicorn
+      hiredis
+      html-to-markdown
+      html2text
+      httpx
+      huey
+      icalendar
+      influxdb
+      livekit-api
+      logging-tree
+      markdown
+      more-itertools
+      pillow
+      psutil
+      psycopg
+      py-vapid
+      pycrdt
+      pydantic
+      pymdown-extensions
+      python-dateutil
+      python-dotenv
+      python-gnupg
+      pytz
+      pywebpush
+      redis
+      requests
+      rich
+      sentry-sdk
+      sqlparse
+      starlette
+      talon-core
+      traitlets
+      typing-extensions
+      tzdata
+      unidecode
+      urllib3
+      uvicorn
+    ]
+    ++ uvicorn.optional-dependencies.standard;
+
+  pythonImportsCheck = [
+    "karrot"
+  ];
+
+  passthru = {
+    inherit emailTemplates frontend;
+    tests = {
+      inherit (nixosTests) karrot;
+    };
+
+    # We follow version from https://codeberg.org/karrot/karrot repo not karrot-backend latest tag
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://codeberg.org/karrot/karrot"
+        "--subpackage=emailTemplates"
+        "--subpackage=frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Tool for grassroots initiatives and groups to coordinate face-to-face activities";
+    homepage = "https://karrot.world/";
+    changelog = "https://codeberg.org/karrot/karrot/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "karrot";
+  };
+})
