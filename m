From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lasuite-messages: init at 0.10.0
Date: Sat, 03 Oct 2026 09:52:43 +0000
Message-ID: <569727.patch.51a08e25a52d@nixpkgs.nixlore.dev>
In-Reply-To: <569727@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727/commits/51a08e25a52d4adb7cb3929857b52f86fc236b05
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-messages/frontend.nix |  45 ++++
 pkgs/by-name/la/lasuite-messages/package.nix  | 147 +++++++++++++
 .../by-name/la/lasuite-messages/secrets.patch | 199 ++++++++++++++++++
 3 files changed, 391 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-messages/frontend.nix
 create mode 100644 pkgs/by-name/la/lasuite-messages/package.nix
 create mode 100644 pkgs/by-name/la/lasuite-messages/secrets.patch

diff --git a/pkgs/by-name/la/lasuite-messages/frontend.nix b/pkgs/by-name/la/lasuite-messages/frontend.nix
new file mode 100644
index 000000000000..86272d2f7c76
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-messages/frontend.nix
@@ -0,0 +1,45 @@
+{
+  src,
+  version,
+  meta,
+  fetchNpmDeps,
+  buildNpmPackage,
+}:
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "lasuite-messages-frontend";
+  inherit src version;
+
+  sourceRoot = "${finalAttrs.src.name}/src/frontend";
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs)
+      version
+      src
+      sourceRoot
+      ;
+    fetcherVersion = 2;
+
+    hash = "sha256-C1dIeWDMdkFWZfSq+zl0CVIxrrD5C8klrDoYSnI6BK4=";
+  };
+
+  npmDepsFetcherVersion = 2;
+  npmBuildScript = "build";
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"node": "24.18.0"' '"node": "^24.18.0"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist/ $out
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    description = "Messages is a full communication platform enabling teams to collaborate on emails through shared or personal mailboxes";
+  };
+})
diff --git a/pkgs/by-name/la/lasuite-messages/package.nix b/pkgs/by-name/la/lasuite-messages/package.nix
new file mode 100644
index 000000000000..3de8fce3b64c
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-messages/package.nix
@@ -0,0 +1,147 @@
+{
+  callPackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3,
+}:
+let
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "messages";
+    tag = "v${version}";
+    hash = "sha256-E2XD5+rZldA7TFYFBnUleWRqCshu0oP+aG7VIfQUKUo=";
+  };
+
+  meta = {
+    homepage = "https://github.com/suitenumerique/messages";
+    changelog = "https://github.com/suitenumerique/messages/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.linux;
+  };
+
+  frontend = callPackage ./frontend.nix { inherit src version meta; };
+
+  python = python3.override {
+    self = python;
+    packageOverrides = (self: super: { django = super.django_5; });
+  };
+in
+python.pkgs.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "lasuite-messages";
+  pyproject = true;
+  inherit src version;
+
+  sourceRoot = "${finalAttrs.src.name}/src/backend";
+
+  patches = [
+    # Allow not to leak secrets into the nix store.
+    # https://github.com/suitenumerique/messages/pull/814
+    ./secrets.patch
+  ];
+
+  build-system = with python.pkgs; [ uv-build ];
+
+  dependencies =
+    with python.pkgs;
+    [
+      boto3
+      botocore
+      celery
+      cryptography
+      defusedxml
+      dj-database-url
+      django
+      django-celery-beat
+      django-celery-results
+      django-configurations
+      django-cors-headers
+      django-countries
+      django-extensions
+      django-fernet-encrypted-fields
+      django-filter
+      django-lasuite
+      django-prometheus
+      django-redis
+      django-storages
+      django-timezone-field
+      djangorestframework
+      dkimpy
+      dnspython
+      drf-spectacular
+      drf-spectacular-sidecar
+      google-auth
+      httpx
+      opensearch-py
+      factory-boy
+      gunicorn
+      icalendar
+      jmap-email
+      jsonschema
+      nested-multipart-parser
+      openai
+      psycopg
+      pyjwt
+      pysocks
+      python-keycloak
+      python-magic
+      pyzstd
+      redis
+      requests
+      sentry-sdk
+      libpff-python
+      url-normalize
+      whitenoise
+      prometheus-client
+      py-vapid
+      http-ece
+    ]
+    ++ celery.optional-dependencies.redis
+    ++ django-lasuite.optional-dependencies.all
+    ++ httpx.optional-dependencies.http2
+    ++ sentry-sdk.optional-dependencies.django;
+
+  pythonRelaxDeps = true;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.12.0,<0.13.0' 'uv_build' \
+      --replace-fail 'name = "messages-backend"' 'name = "messages"'
+  '';
+
+  postBuild = ''
+    export DJANGO_DATA_DIR=$(pwd)/data
+    ${python.pythonOnBuildForHost.interpreter} manage.py collectstatic --no-input --clear
+  '';
+
+  postInstall =
+    let
+      pythonPath = python.pkgs.makePythonPath finalAttrs.passthru.dependencies;
+    in
+    ''
+      mkdir -p $out/{bin,share}
+      cp ./manage.py $out/bin/.manage.py
+      cp -r data/static $out/share
+      chmod +x $out/bin/.manage.py
+      makeWrapper $out/bin/.manage.py $out/bin/messages \
+        --prefix PYTHONPATH : "${pythonPath}"
+      makeWrapper ${lib.getExe python.pkgs.celery} $out/bin/celery \
+        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
+      makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/gunicorn \
+        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
+    '';
+
+  passthru = {
+    inherit frontend;
+    updateScript = nix-update-script { };
+  };
+
+  meta = meta // {
+    description = "Messages is a full communication platform enabling teams to collaborate on emails through shared or personal mailboxes";
+    mainProgram = "messages";
+  };
+})
diff --git a/pkgs/by-name/la/lasuite-messages/secrets.patch b/pkgs/by-name/la/lasuite-messages/secrets.patch
new file mode 100644
index 000000000000..66488a3e14c8
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-messages/secrets.patch
@@ -0,0 +1,199 @@
+From 03443e4545404ceb7256fb1fe77bfbd34229e1ba Mon Sep 17 00:00:00 2001
+From: soyouzpanda <soyouzpanda@soyouzpanda.fr>
+Date: Sat, 3 Oct 2026 12:12:14 +0200
+Subject: [PATCH] =?UTF-8?q?=E2=9C=A8(backend):=20use=20SecretFileValue=20f?=
+ =?UTF-8?q?or=20settings=20with=20sensitive=20data?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+---
+ messages/settings.py | 43 ++++++++++++++++----------------
+ 1 file changed, 22 insertions(+), 21 deletions(-)
+
+diff --git a/messages/settings.py b/messages/settings.py
+index 7d7d0dd8..b7682de3 100644
+--- a/messages/settings.py
++++ b/messages/settings.py
+@@ -19,6 +19,7 @@ from socket import gethostbyname, gethostname
+ import dj_database_url
+ import sentry_sdk
+ from configurations import Configuration, values
++from lasuite.configuration.values import SecretFileValue
+ from sentry_sdk.integrations.django import DjangoIntegration
+ 
+ from core.utils import JSONValue, OptionalBooleanValue, ThrottleRateValue
+@@ -309,7 +310,7 @@ class Base(Configuration):
+     # the public key (and note that rotating it orphans every existing web
+     # subscription — clients must re-subscribe). Run
+     # ``derive_vapid_public_key --verify`` to check the configured pair matches.
+-    PUSH_VAPID_PRIVATE_KEY = values.Value(
++    PUSH_VAPID_PRIVATE_KEY = SecretFileValue(
+         None,
+         environ_name="PUSH_VAPID_PRIVATE_KEY",
+         environ_prefix=None,
+@@ -321,7 +322,7 @@ class Base(Configuration):
+     # Required for Web Push: /config serves it verbatim and never derives it (so
+     # the web worker need not import the push graph). Obtain it once from the
+     # private key with the ``derive_vapid_public_key`` management command.
+-    PUSH_VAPID_PUBLIC_KEY = values.Value(
++    PUSH_VAPID_PUBLIC_KEY = SecretFileValue(
+         None,
+         environ_name="PUSH_VAPID_PUBLIC_KEY",
+         environ_prefix=None,
+@@ -344,7 +345,7 @@ class Base(Configuration):
+ 
+     # Security
+     ALLOWED_HOSTS = values.ListValue([])
+-    SECRET_KEY = values.Value(None)
++    SECRET_KEY = SecretFileValue(None)
+     SERVER_TO_SERVER_API_TOKENS = values.ListValue([])
+ 
+     # SSRF allowlist: hostnames that bypass the private/internal-IP checks in
+@@ -380,7 +381,7 @@ class Base(Configuration):
+                 "messages", environ_name="DB_NAME", environ_prefix=None
+             ),
+             "USER": values.Value("dbuser", environ_name="DB_USER", environ_prefix=None),
+-            "PASSWORD": values.Value(
++            "PASSWORD": SecretFileValue(
+                 "dbpass", environ_name="DB_PASSWORD", environ_prefix=None
+             ),
+             "HOST": values.Value(
+@@ -441,11 +442,11 @@ class Base(Configuration):
+                     environ_name="STORAGE_MESSAGE_IMPORTS_BUCKET_NAME",
+                     environ_prefix=None,
+                 ),
+-                "access_key": values.Value(
++                "access_key": SecretFileValue(
+                     environ_name="STORAGE_MESSAGE_IMPORTS_ACCESS_KEY",
+                     environ_prefix=None,
+                 ),
+-                "secret_key": values.Value(
++                "secret_key": SecretFileValue(
+                     environ_name="STORAGE_MESSAGE_IMPORTS_SECRET_KEY",
+                     environ_prefix=None,
+                 ),
+@@ -470,11 +471,11 @@ class Base(Configuration):
+                     environ_name="STORAGE_MESSAGE_BLOBS_BUCKET_NAME",
+                     environ_prefix=None,
+                 ),
+-                "access_key": values.Value(
++                "access_key": SecretFileValue(
+                     environ_name="STORAGE_MESSAGE_BLOBS_ACCESS_KEY",
+                     environ_prefix=None,
+                 ),
+-                "secret_key": values.Value(
++                "secret_key": SecretFileValue(
+                     environ_name="STORAGE_MESSAGE_BLOBS_SECRET_KEY",
+                     environ_prefix=None,
+                 ),
+@@ -492,7 +493,7 @@ class Base(Configuration):
+     # deploy/env/backend.defaults (and the matching mta-in.defaults), the
+     # same way DJANGO_SECRET_KEY is handled. Unset → None → all MTA auth fails
+     # closed.
+-    MDA_API_SECRET = values.Value(
++    MDA_API_SECRET = SecretFileValue(
+         None, environ_name="MDA_API_SECRET", environ_prefix=None
+     )
+ 
+@@ -528,7 +529,7 @@ class Base(Configuration):
+     CALDAV_DEFAULT_URL = values.Value(
+         None, environ_name="CALDAV_DEFAULT_URL", environ_prefix=None
+     )
+-    CALDAV_DEFAULT_PASSWORD = values.Value(
++    CALDAV_DEFAULT_PASSWORD = SecretFileValue(
+         None, environ_name="CALDAV_DEFAULT_PASSWORD", environ_prefix=None
+     )
+     # Public URL of the default calendar web UI (e.g. a hosted Calendars
+@@ -594,7 +595,7 @@ class Base(Configuration):
+     MTA_OUT_RELAY_USERNAME = values.Value(
+         None, environ_name="MTA_OUT_RELAY_USERNAME", environ_prefix=None
+     )
+-    MTA_OUT_RELAY_PASSWORD = values.Value(
++    MTA_OUT_RELAY_PASSWORD = SecretFileValue(
+         None, environ_name="MTA_OUT_RELAY_PASSWORD", environ_prefix=None
+     )
+ 
+@@ -629,7 +630,7 @@ class Base(Configuration):
+         environ_name="MESSAGES_SELFCHECK_TO",
+         environ_prefix=None,
+     )
+-    MESSAGES_SELFCHECK_SECRET = values.Value(
++    MESSAGES_SELFCHECK_SECRET = SecretFileValue(
+         "self-check-secret-for-dev",
+         environ_name="MESSAGES_SELFCHECK_SECRET",
+         environ_prefix=None,
+@@ -843,7 +844,7 @@ class Base(Configuration):
+     )
+ 
+     # DNS Provider settings
+-    DNS_SCALEWAY_API_TOKEN = values.Value(
++    DNS_SCALEWAY_API_TOKEN = SecretFileValue(
+         None, environ_name="DNS_SCALEWAY_API_TOKEN", environ_prefix=None
+     )
+     DNS_SCALEWAY_PROJECT_ID = values.Value(
+@@ -863,10 +864,10 @@ class Base(Configuration):
+     AWS_S3_ENDPOINT_URL = values.Value(
+         environ_name="AWS_S3_ENDPOINT_URL", environ_prefix=None
+     )
+-    AWS_S3_ACCESS_KEY_ID = values.Value(
++    AWS_S3_ACCESS_KEY_ID = SecretFileValue(
+         environ_name="AWS_S3_ACCESS_KEY_ID", environ_prefix=None
+     )
+-    AWS_S3_SECRET_ACCESS_KEY = values.Value(
++    AWS_S3_SECRET_ACCESS_KEY = SecretFileValue(
+         environ_name="AWS_S3_SECRET_ACCESS_KEY", environ_prefix=None
+     )
+     AWS_S3_REGION_NAME = values.Value(
+@@ -1201,7 +1202,7 @@ class Base(Configuration):
+     OIDC_RP_CLIENT_ID = values.Value(
+         "st_messages", environ_name="OIDC_RP_CLIENT_ID", environ_prefix=None
+     )
+-    OIDC_RP_CLIENT_SECRET = values.Value(
++    OIDC_RP_CLIENT_SECRET = SecretFileValue(
+         None,
+         environ_name="OIDC_RP_CLIENT_SECRET",
+         environ_prefix=None,
+@@ -1330,7 +1331,7 @@ class Base(Configuration):
+     KEYCLOAK_CLIENT_ID = values.Value(
+         None, environ_name="KEYCLOAK_CLIENT_ID", environ_prefix=None
+     )
+-    KEYCLOAK_CLIENT_SECRET = values.Value(
++    KEYCLOAK_CLIENT_SECRET = SecretFileValue(
+         None,
+         environ_name="KEYCLOAK_CLIENT_SECRET",
+         environ_prefix=None,
+@@ -1345,18 +1346,18 @@ class Base(Configuration):
+         default=False, environ_name="ENABLE_PROMETHEUS", environ_prefix=None
+     )
+ 
+-    PROMETHEUS_API_KEY = values.Value(
++    PROMETHEUS_API_KEY = SecretFileValue(
+         None, environ_name="PROMETHEUS_API_KEY", environ_prefix=None
+     )
+ 
+     # DEPRECATED: ignored since global api_key Channels landed.
+     # Kept only so AppConfig.ready() can emit a deprecation warning when
+     # either env var is set. Migrate to a global api_key Channel.
+-    METRICS_API_KEY = values.Value(
++    METRICS_API_KEY = SecretFileValue(
+         None, environ_name="METRICS_API_KEY", environ_prefix=None
+     )
+ 
+-    PROVISIONING_API_KEY = values.Value(
++    PROVISIONING_API_KEY = SecretFileValue(
+         None, environ_name="PROVISIONING_API_KEY", environ_prefix=None
+     )
+ 
+@@ -1367,7 +1368,7 @@ class Base(Configuration):
+     )
+ 
+     # AI
+-    AI_API_KEY = values.Value(None, environ_name="AI_API_KEY", environ_prefix=None)
++    AI_API_KEY = SecretFileValue(None, environ_name="AI_API_KEY", environ_prefix=None)
+     AI_BASE_URL = values.Value(None, environ_name="AI_BASE_URL", environ_prefix=None)
+     AI_MODEL = values.Value(None, environ_name="AI_MODEL", environ_prefix=None)
+ 
+-- 
+2.54.0
+
