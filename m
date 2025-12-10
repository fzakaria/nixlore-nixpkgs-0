From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lasuite-meet: adjust dependencies
Date: Wed, 10 Dec 2025 15:52:12 +0000
Message-ID: <469628.patch.8ba7d9e5b45c@nixpkgs.nixlore.dev>
In-Reply-To: <469628@nixpkgs.nixlore.dev>
References: <469628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469628/commits/8ba7d9e5b45ca4ac9a7d61d6d31f535c5f2737dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package extras have been missing up until now.
---
 pkgs/by-name/la/lasuite-meet/package.nix | 81 +++++++++++++-----------
 1 file changed, 43 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index cd0cab878064..020f75f210f0 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -32,44 +32,49 @@ python.pkgs.buildPythonApplication rec {
 
   build-system = with python.pkgs; [ setuptools ];
 
-  dependencies = with python.pkgs; [
-    aiohttp
-    boto3
-    brevo-python
-    brotli
-    celery
-    django
-    django-configurations
-    django-cors-headers
-    django-countries
-    django-extensions
-    django-lasuite
-    django-parler
-    django-redis
-    django-storages
-    django-timezone-field
-    djangorestframework
-    dockerflow
-    drf-spectacular
-    drf-spectacular-sidecar
-    easy-thumbnails
-    factory-boy
-    gunicorn
-    jsonschema
-    june-analytics-python
-    livekit-api
-    markdown
-    mozilla-django-oidc
-    nested-multipart-parser
-    psycopg
-    pyjwt
-    pyopenssl
-    python-frontmatter
-    redis
-    requests
-    sentry-sdk
-    whitenoise
-  ];
+  dependencies =
+    with python.pkgs;
+    [
+      aiohttp
+      boto3
+      brevo-python
+      brotli
+      celery
+      django
+      django-configurations
+      django-cors-headers
+      django-countries
+      django-extensions
+      django-lasuite
+      django-parler
+      django-redis
+      django-storages
+      django-timezone-field
+      djangorestframework
+      dockerflow
+      drf-spectacular
+      drf-spectacular-sidecar
+      easy-thumbnails
+      factory-boy
+      gunicorn
+      jsonschema
+      june-analytics-python
+      livekit-api
+      markdown
+      mozilla-django-oidc
+      nested-multipart-parser
+      psycopg
+      pyjwt
+      pyopenssl
+      python-frontmatter
+      redis
+      requests
+      sentry-sdk
+      whitenoise
+    ]
+    ++ celery.optional-dependencies.redis
+    ++ django-lasuite.optional-dependencies.all
+    ++ django-storages.optional-dependencies.s3;
 
   pythonRelaxDeps = true;
 
