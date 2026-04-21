From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:05 +0000
Message-ID: <512046.patch.fe68ece088e2@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/fe68ece088e299964e80a4f2c709901dcdbf91c1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-oauth-toolkit-3.4-compat.patch     | 98 +++++++++++++++++++
 pkgs/by-name/fu/funkwhale/package.nix         | 10 +-
 2 files changed, 106 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch

diff --git a/pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch b/pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch
new file mode 100644
index 000000000000..c4a2b373843d
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/django-oauth-toolkit-3.4-compat.patch
@@ -0,0 +1,98 @@
+diff --git a/funkwhale_api/users/migrations/0029_django_oauth_toolkit_3_4_compat.py b/funkwhale_api/users/migrations/0029_django_oauth_toolkit_3_4_compat.py
+new file mode 100644
+--- /dev/null
++++ b/funkwhale_api/users/migrations/0029_django_oauth_toolkit_3_4_compat.py
+@@ -0,0 +1,93 @@
++import hashlib
++
++from django.conf import settings
++from django.db import migrations, models
++import oauth2_provider.models
++from oauth2_provider.settings import oauth2_settings
++
++
++def forwards_backfill_token_checksum(apps, schema_editor):
++    RefreshToken = apps.get_model("users", "RefreshToken")
++    db_alias = schema_editor.connection.alias
++    batch = []
++    for refresh_token in RefreshToken._default_manager.using(db_alias).only("pk", "token").iterator():
++        refresh_token.token_checksum = hashlib.sha256(refresh_token.token.encode("utf-8")).hexdigest()
++        batch.append(refresh_token)
++        if len(batch) >= 1000:
++            RefreshToken._default_manager.using(db_alias).bulk_update(batch, ["token_checksum"])
++            batch = []
++    if batch:
++        RefreshToken._default_manager.using(db_alias).bulk_update(batch, ["token_checksum"])
++
++
++class Migration(migrations.Migration):
++    dependencies = [
++        ("users", "0028_check_appliation_scope"),
++    ]
++
++    operations = [
++        migrations.AddField(
++            model_name="accesstoken",
++            name="resource",
++            field=oauth2_provider.models.ResourceJSONField(blank=True, default=list, verbose_name="resource"),
++        ),
++        migrations.AddField(
++            model_name="grant",
++            name="resource",
++            field=oauth2_provider.models.ResourceJSONField(blank=True, default=list, verbose_name="resource"),
++        ),
++        migrations.AddField(
++            model_name="refreshtoken",
++            name="resource",
++            field=oauth2_provider.models.ResourceJSONField(blank=True, default=list, verbose_name="resource"),
++        ),
++        migrations.AddField(
++            model_name="application",
++            name="cimd_expires_at",
++            field=models.DateTimeField(
++                blank=True,
++                default=None,
++                help_text="When the cached Client ID Metadata Document should be re-fetched",
++                null=True,
++                verbose_name="CIMD expires at",
++            ),
++        ),
++        migrations.AddField(
++            model_name="application",
++            name="registration_source",
++            field=models.CharField(
++                choices=[
++                    ("manual", "Manual"),
++                    ("dcr", "Dynamic Client Registration"),
++                    ("cimd", "Client ID Metadata Document"),
++                ],
++                default="manual",
++                help_text="How this application was registered (manual, DCR per RFC 7591, or CIMD)",
++                max_length=32,
++                verbose_name="registration source",
++            ),
++        ),
++        migrations.AddField(
++            model_name="refreshtoken",
++            name="token_checksum",
++            field=oauth2_provider.models.TokenChecksumField(blank=True, null=True, max_length=64, verbose_name="token checksum"),
++        ),
++        migrations.AlterUniqueTogether(
++            name="refreshtoken",
++            unique_together=set(),
++        ),
++        migrations.RunPython(forwards_backfill_token_checksum, migrations.RunPython.noop),
++        migrations.AlterField(
++            model_name="refreshtoken",
++            name="token_checksum",
++            field=oauth2_provider.models.TokenChecksumField(blank=False, max_length=64, db_index=True, verbose_name="token checksum"),
++        ),
++        migrations.AlterUniqueTogether(
++            name="refreshtoken",
++            unique_together={("token_checksum", "revoked")},
++        ),
++        migrations.AddIndex(
++            model_name="refreshtoken",
++            index=models.Index(fields=["token_family"], name="users_refre_token_f_8d266b_idx"),
++        ),
++    ]
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 5a84f311696b..162e75a4a62f 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -13,7 +13,7 @@
 }:
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "funkwhale";
-  version = "2.0.17";
+  version = "2.0.18";
   pyproject = true;
 
   strictDeps = true;
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "funkwhale";
     repo = "funkwhale";
     tag = finalAttrs.version;
-    hash = "sha256-OOICdc86TspoAeqhiFKk0tTX7n4dki6YMtZk28x5p4Y=";
+    hash = "sha256-CyQ8YSGwUTcx9BU9jj+xvSDeiLsdVXdHvxZAfrEup+g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/api";
@@ -49,6 +49,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # redis-py >= 8.0 defaults socket_timeout to 5s, clashing with channels_redis's
     # 5s brpop timeout and causing WebSocket TimeoutErrors on idle activity streams.
     ./channels-redis-timeout.patch
+
+    # Fix compatibility with django-oauth-toolkit >= 3.4 where AbstractAccessToken,
+    # AbstractRefreshToken, AbstractGrant gained RFC 8707 'resource' and AbstractApplication
+    # gained 'registration_source' and 'cimd_expires_at'. Since Funkwhale swaps these models,
+    # it must provide a migration for the new columns.
+    ./django-oauth-toolkit-3.4-compat.patch
   ];
 
   build-system = with python3.pkgs; [
