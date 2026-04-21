From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:06 +0000
Message-ID: <512046.patch.4783b53f1913@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/4783b53f19139103c1958b432f463b41304071b8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-oauth-toolkit-3.4-compat.patch     | 98 -------------------
 pkgs/by-name/fu/funkwhale/package.nix         | 40 ++++----
 2 files changed, 23 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch

diff --git a/pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch b/pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch
deleted file mode 100644
index c4a2b373843d..000000000000
--- a/pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch
+++ /dev/null
@@ -1,98 +0,0 @@
-diff --git a/funkwhale_api/users/migrations/0029_django_oauth_toolkit_3_4_compat.py b/funkwhale_api/users/migrations/0029_django_oauth_toolkit_3_4_compat.py
-new file mode 100644
---- /dev/null
-+++ b/funkwhale_api/users/migrations/0029_django_oauth_toolkit_3_4_compat.py
-@@ -0,0 +1,93 @@
-+import hashlib
-+
-+from django.conf import settings
-+from django.db import migrations, models
-+import oauth2_provider.models
-+from oauth2_provider.settings import oauth2_settings
-+
-+
-+def forwards_backfill_token_checksum(apps, schema_editor):
-+    RefreshToken = apps.get_model("users", "RefreshToken")
-+    db_alias = schema_editor.connection.alias
-+    batch = []
-+    for refresh_token in RefreshToken._default_manager.using(db_alias).only("pk", "token").iterator():
-+        refresh_token.token_checksum = hashlib.sha256(refresh_token.token.encode("utf-8")).hexdigest()
-+        batch.append(refresh_token)
-+        if len(batch) >= 1000:
-+            RefreshToken._default_manager.using(db_alias).bulk_update(batch, ["token_checksum"])
-+            batch = []
-+    if batch:
-+        RefreshToken._default_manager.using(db_alias).bulk_update(batch, ["token_checksum"])
-+
-+
-+class Migration(migrations.Migration):
-+    dependencies = [
-+        ("users", "0028_check_appliation_scope"),
-+    ]
-+
-+    operations = [
-+        migrations.AddField(
-+            model_name="accesstoken",
-+            name="resource",
-+            field=oauth2_provider.models.ResourceJSONField(blank=True, default=list, verbose_name="resource"),
-+        ),
-+        migrations.AddField(
-+            model_name="grant",
-+            name="resource",
-+            field=oauth2_provider.models.ResourceJSONField(blank=True, default=list, verbose_name="resource"),
-+        ),
-+        migrations.AddField(
-+            model_name="refreshtoken",
-+            name="resource",
-+            field=oauth2_provider.models.ResourceJSONField(blank=True, default=list, verbose_name="resource"),
-+        ),
-+        migrations.AddField(
-+            model_name="application",
-+            name="cimd_expires_at",
-+            field=models.DateTimeField(
-+                blank=True,
-+                default=None,
-+                help_text="When the cached Client ID Metadata Document should be re-fetched",
-+                null=True,
-+                verbose_name="CIMD expires at",
-+            ),
-+        ),
-+        migrations.AddField(
-+            model_name="application",
-+            name="registration_source",
-+            field=models.CharField(
-+                choices=[
-+                    ("manual", "Manual"),
-+                    ("dcr", "Dynamic Client Registration"),
-+                    ("cimd", "Client ID Metadata Document"),
-+                ],
-+                default="manual",
-+                help_text="How this application was registered (manual, DCR per RFC 7591, or CIMD)",
-+                max_length=32,
-+                verbose_name="registration source",
-+            ),
-+        ),
-+        migrations.AddField(
-+            model_name="refreshtoken",
-+            name="token_checksum",
-+            field=oauth2_provider.models.TokenChecksumField(blank=True, null=True, max_length=64, verbose_name="token checksum"),
-+        ),
-+        migrations.AlterUniqueTogether(
-+            name="refreshtoken",
-+            unique_together=set(),
-+        ),
-+        migrations.RunPython(forwards_backfill_token_checksum, migrations.RunPython.noop),
-+        migrations.AlterField(
-+            model_name="refreshtoken",
-+            name="token_checksum",
-+            field=oauth2_provider.models.TokenChecksumField(blank=False, max_length=64, db_index=True, verbose_name="token checksum"),
-+        ),
-+        migrations.AlterUniqueTogether(
-+            name="refreshtoken",
-+            unique_together={("token_checksum", "revoked")},
-+        ),
-+        migrations.AddIndex(
-+            model_name="refreshtoken",
-+            index=models.Index(fields=["token_family"], name="users_refre_token_f_8d266b_idx"),
-+        ),
-+    ]
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 162e75a4a62f..b53def8c8da8 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchFromGitHub,
   python3,
   callPackage,
   fetchFromGitLab,
@@ -11,6 +12,22 @@
 
   nixosTests,
 }:
+let
+  # Pin to 3.1.0 to match upstream poetry.lock, with >= 3.4 DB migration required
+  django-oauth-toolkit' = (python3.pkgs.django-oauth-toolkit.overridePythonAttrs (old: {
+    version = "3.1.0";
+    src = fetchFromGitHub {
+      owner = "django-oauth";
+      repo = "django-oauth-toolkit";
+      tag = "3.1.0";
+      hash = "sha256-c7LaB8426qjwDveec3BghqCEtPs572PTVodvLAO2CcQ=";
+    };
+    preCheck = ''
+      export DJANGO_SETTINGS_MODULE=tests.settings
+    '';
+    doCheck = true;
+  }));
+in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "funkwhale";
   version = "2.0.18";
@@ -30,31 +47,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/api";
 
   patches = [
-    # `unicode-slugify` was removed from nixpkgs.
-    # See https://github.com/NixOS/nixpkgs/pull/448893.
+    # unicode-slugify was dropped from nixpkgs (#448893); replace with python-slugify
     ./replace-unicode-slugify.patch
 
+    # mock filesystem access in tests to avoid probing / in the build sandbox
     ./fix-root-filesystem-tests.patch
 
-    # Fix compatibility with django-allauth >= 65.18 where filter_users_by_username
-    # was moved from allauth.account.auth_backends to allauth.account.internal.userkit.
+    # compatibility with django-allauth >= 65.18
     ./django-allauth-compat.patch
 
-    # Fix Celery task argument validation on Python 3.14 / Celery >= 5.5.
-    # Celery unwraps __wrapped__ when checking arguments, causing @require_instance
-    # to reject keyword arguments like upload_id.
+    # fix celery task argument validation on Python 3.14
     ./celery-python314-compat.patch
 
-    # Disable socket_timeout in channels_redis host configuration.
-    # redis-py >= 8.0 defaults socket_timeout to 5s, clashing with channels_redis's
-    # 5s brpop timeout and causing WebSocket TimeoutErrors on idle activity streams.
+    # prevent idle WebSocket disconnects under redis-py >= 8.0 default socket timeout
     ./channels-redis-timeout.patch
-
-    # Fix compatibility with django-oauth-toolkit >= 3.4 where AbstractAccessToken,
-    # AbstractRefreshToken, AbstractGrant gained RFC 8707 'resource' and AbstractApplication
-    # gained 'registration_source' and 'cimd_expires_at'. Since Funkwhale swaps these models,
-    # it must provide a migration for the new columns.
-    ./django-oauth-toolkit-3.4-compat.patch
   ];
 
   build-system = with python3.pkgs; [
@@ -83,7 +89,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       django-dynamic-preferences
       django-environ
       django-filter
-      django-oauth-toolkit
+      django-oauth-toolkit'
       django-redis
       django-silk
       django-storages
