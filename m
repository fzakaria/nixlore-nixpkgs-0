From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] froide-food
Date: Sun, 09 Nov 2025 08:53:38 +0000
Message-ID: <460003.patch.8a4990c64254@nixpkgs.nixlore.dev>
In-Reply-To: <460003@nixpkgs.nixlore.dev>
References: <460003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460003/commits/8a4990c642545ba98867e0ad633106ae011c9f17
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/froide-food.nix |    3 +-
 .../fr/froide-food/add_settings_py.patch      | 2030 ++++++++++-------
 .../froide_avoid_loading_account_module.patch |   18 +
 .../fr/froide-food/load_extra_settings.patch  |   15 +
 pkgs/by-name/fr/froide-food/package.nix       |   63 +-
 5 files changed, 1250 insertions(+), 879 deletions(-)
 create mode 100644 pkgs/by-name/fr/froide-food/froide_avoid_loading_account_module.patch
 create mode 100644 pkgs/by-name/fr/froide-food/load_extra_settings.patch

diff --git a/nixos/modules/services/web-apps/froide-food.nix b/nixos/modules/services/web-apps/froide-food.nix
index c5540be3e254..e876c5fcea11 100644
--- a/nixos/modules/services/web-apps/froide-food.nix
+++ b/nixos/modules/services/web-apps/froide-food.nix
@@ -192,6 +192,7 @@ in
             PYTHONPATH = "${pkg.pythonPath}:${pkg}/${pkg.python.sitePackages}";
             GDAL_LIBRARY_PATH = "${pkgs.gdal}/lib/libgdal.so";
             GEOS_LIBRARY_PATH = "${pkgs.geos}/lib/libgeos_c.so";
+            DJANGO_CONFIGURATION = "Production";
           }
           // lib.optionalAttrs (cfg.secretKeyFile != null) {
             SECRET_KEY_FILE = cfg.secretKeyFile;
@@ -210,7 +211,7 @@ in
           script = ''
             ${pkg.python.pkgs.uvicorn}/bin/uvicorn --uds /run/froide-food/froide-food.socket \
               --app-dir ${pkg}/${pkg.python.sitePackages}/froide_food \
-              project.asgi:application
+              froide_food.asgi:application
           '';
         };
       };
diff --git a/pkgs/by-name/fr/froide-food/add_settings_py.patch b/pkgs/by-name/fr/froide-food/add_settings_py.patch
index 9735f0901e9e..9da09dab1589 100644
--- a/pkgs/by-name/fr/froide-food/add_settings_py.patch
+++ b/pkgs/by-name/fr/froide-food/add_settings_py.patch
@@ -1,909 +1,1215 @@
-diff --git a/froide_food/settings.py b/froide_food/settings.py
+diff --git a/froide_food/admin.py b/froide_food/admin.py
+index 5824839..0b3c5ec 100644
+--- a/froide_food/admin.py
++++ b/froide_food/admin.py
+@@ -7,10 +7,31 @@ from django.utils import timezone
+ 
+ from leaflet.admin import LeafletGeoAdmin
+ 
+-from froide.account.models import User, UserTag
+-from froide.foirequest.models import FoiRequest
+-from froide.helper.admin_utils import make_nullfilter
+-from froide.helper.csv_utils import export_csv_response
++# from froide.account.models import User, UserTag
++# from froide.foirequest.models import FoiRequest
++# from froide.helper.admin_utils import make_nullfilter
++# from froide.helper.csv_utils import export_csv_response
++
++
++def make_nullfilter(field_name, label=None):
++    return field_name
++
++
++def User():
++    return True
++
++
++def UserTag():
++    return True
++
++
++def FoiRequest():
++    return True
++
++
++def export_csv_response():
++    return True
++
+ 
+ from .models import (
+     FoodAuthorityStatus,
+@@ -22,11 +43,7 @@ from .models import (
+ 
+ class VenueRequestItemInlineAdmin(admin.StackedInline):
+     model = VenueRequestItem
+-    raw_id_fields = (
+-        "venue",
+-        "foirequest",
+-        "publicbody",
+-    )
++    raw_id_fields = ("venue",)  # foirequest, publicbody entfernt
+ 
+ 
+ class VenueRequestAdmin(LeafletGeoAdmin):
+@@ -126,23 +143,19 @@ class VenueRequestItemAdmin(admin.ModelAdmin):
+         "timestamp",
+     )
+     list_filter = (
+-        "foirequest__status",
+-        "foirequest__resolution",
+         make_nullfilter("checked_date", "Wurde geprüft"),
+-    )
++    )  # foirequest__status, foirequest__resolution entfernt
+     date_hierarchy = "timestamp"
+-    raw_id_fields = ("venue", "foirequest", "publicbody")
++    raw_id_fields = ("venue",)  # foirequest, publicbody entfernt
+ 
+     actions = ["remove_unconfirmed"]
+ 
+     def get_querset(self, request):
+-        return super().get_querset().prefetch_related("venue", "foirequest")
++        return super().get_querset().prefetch_related("venue")
+ 
+     def remove_unconfirmed(self, request, queryset):
+         week_ago = timezone.now() - timedelta(days=7)
+-        queryset = queryset.filter(
+-            timestamp__lt=week_ago, foirequest__status="awaiting_user_confirmation"
+-        )
++        queryset = queryset.filter(timestamp__lt=week_ago)
+         for vri in queryset:
+             venue = vri.venue
+             vri.delete()
+@@ -157,10 +170,8 @@ class FoodSafetyReportAdmin(admin.ModelAdmin):
+     raw_id_fields = (
+         "venue",
+         "request_item",
+-        "message",
+-        "attachment",
+         "amenity",
+-    )
++    )  # message, attachment entfernt
+     list_display = (
+         "venue",
+         "date",
+@@ -171,8 +182,7 @@ class FoodSafetyReportAdmin(admin.ModelAdmin):
+     list_filter = (
+         "complaints",
+         "disgusting",
+-        make_nullfilter("attachment", "Hat Anhang"),
+-    )
++    )  # attachment-Filter entfernt
+ 
+     def changelist_view(self, request, extra_context=None):
+         response = super().changelist_view(
+@@ -191,7 +201,7 @@ class FoodSafetyReportAdmin(admin.ModelAdmin):
+ 
+ 
+ class FoodAuthorityStatusAdmin(admin.ModelAdmin):
+-    raw_id_fields = ("publicbodies",)
++    raw_id_fields = ()  # publicbodies entfernt (M2M-Feld existiert nicht mehr)
+     list_display = (
+         "title",
+         "cooperative",
+diff --git a/froide_food/api_views.py b/froide_food/api_views.py
+index 61fb3ae..7d87a16 100644
+--- a/froide_food/api_views.py
++++ b/froide_food/api_views.py
+@@ -4,8 +4,8 @@ from rest_framework import serializers, status, viewsets
+ from rest_framework.response import Response
+ from rest_framework.throttling import UserRateThrottle
+ 
+-from froide.foirequest.auth import throttle_action
+-from froide.publicbody.serializers import PublicBodySerializer
++# from froide.foirequest.auth import throttle_action
++# from froide.publicbody.serializers import PublicBodySerializer
+ 
+ from .models import FoodAuthorityStatus
+ from .utils import get_hygiene_publicbodies, get_request_count, make_request_url
+@@ -47,7 +47,7 @@ class VenueSerializer(serializers.Serializer):
+     custom = serializers.BooleanField(required=False, default=False)
+ 
+     requests = VenueRequestSerializer(many=True)
+-    publicbody = PublicBodySerializer(required=False)
++    # publicbody = PublicBodySerializer(required=False)
+     makeRequestURL = serializers.CharField(required=False)
+     userRequestCount = serializers.IntegerField(required=False)
+ 
+@@ -182,7 +182,7 @@ class VenueViewSet(viewsets.ViewSet):
+         serializer = VenueSerializer(place, context={"request": request})
+         return Response({"result": serializer.data, "error": False})
+ 
+-    @throttle_action((CreateVenueThrottle,))
++    # @throttle_action((CreateVenueThrottle,))
+     def create(self, request, *args, **kwargs):
+         serializer = VenueSerializer(data=request.data)
+         serializer.is_valid(raise_exception=True)
+diff --git a/froide_food/apps.py b/froide_food/apps.py
+index a6c4cc3..6175b56 100644
+--- a/froide_food/apps.py
++++ b/froide_food/apps.py
+@@ -10,26 +10,26 @@ class FroideFoodConfig(AppConfig):
+ 
+     def ready(self):
+         from django_amenities import registry as amenities_registry
+-        from froide.account.export import registry as export_registry
+-        from froide.api import api_router
+-        from froide.foirequest.models import FoiRequest
++        # from froide.account.export import registry as export_registry
++        # from froide.api import api_router
++        # from froide.foirequest.models import FoiRequest
+ 
+         from .api_views import VenueViewSet
+         from .listeners import connect_request_object, connect_request_status_changed
+         from .updater import FoodUpdater
+ 
+-        api_router.register(r"venue", VenueViewSet, basename="venue")
++        # api_router.register(r"venue", VenueViewSet, basename="venue")
+ 
+-        export_registry.register(export_user_data)
++        # export_registry.register(export_user_data)
+ 
+-        FoiRequest.request_created.connect(connect_request_object)
+-        FoiRequest.status_changed.connect(connect_request_status_changed)
++        # FoiRequest.request_created.connect(connect_request_object)
++        # FoiRequest.status_changed.connect(connect_request_status_changed)
+ 
+         amenities_registry.register(FoodUpdater())
+ 
+ 
+ def export_user_data(user):
+-    from froide.foirequest.models.request import get_absolute_domain_short_url
++    # from froide.foirequest.models.request import get_absolute_domain_short_url
+ 
+     from .models import VenueRequestItem
+ 
+@@ -45,7 +45,7 @@ def export_user_data(user):
+                 {
+                     "venue": v.venue.to_place(),
+                     "timestamp": v.timestamp.isoformat(),
+-                    "request": get_absolute_domain_short_url(v.foirequest_id),
++                    "request": "test", # get_absolute_domain_short_url(v.foirequest_id),
+                 }
+                 for v in venue_requests
+             ]
+diff --git a/froide_food/asgi.py b/froide_food/asgi.py
 new file mode 100644
-index 0000000..dc82df1
+index 0000000..ce3b58e
 --- /dev/null
-+++ b/froide_food/settings.py
-@@ -0,0 +1,903 @@
-+import os
-+import re
-+from pathlib import Path
-+
-+from django.utils.translation import gettext_lazy as _
-+
-+from celery.schedules import crontab
-+from configurations import Configuration, importer, values
-+
-+importer.install(check_options=True)
-+
-+
-+def rec(x: str) -> re.Pattern:
-+    return re.compile(x, re.I | re.U)
-+
-+
-+class Base(Configuration):
-+    DEBUG = values.BooleanValue(True)
-+    CONN_MAX_AGE = None
-+
-+    INSTALLED_APPS = values.ListValue(
-+        [
-+            "django.contrib.auth",
-+            "django.contrib.contenttypes",
-+            "django.contrib.sessions",
-+            "django.contrib.sites",
-+            "django.contrib.messages",
-+            "django.contrib.staticfiles",
-+            # overwrite admin templates and
-+            # management command in django_elasticsearch_dsl
-+            "froide.helper",
-+            "django.contrib.admin",
-+            "django_comments",
-+            "django.contrib.flatpages",
-+            "django.contrib.sitemaps",
-+            "django.contrib.humanize",
-+            "django.contrib.gis",
-+            "channels",
-+            # external
-+            "django_elasticsearch_dsl",
-+            "taggit",
-+            "storages",
-+            "treebeard",
-+            "parler",
-+            "django_filters",
-+            "leaflet",
-+            "django_json_widget",
-+            "django_celery_beat",
-+            "mfa",
-+            "easy_thumbnails",
-+            # local
-+            "froide.foirequest",
-+            "froide.follow",
-+            "froide.foirequestfollower",  # needs to come after foirequest
-+            "froide.frontpage",
-+            "froide.georegion",
-+            "froide.publicbody",
-+            "froide.document",
-+            "froide.letter",
-+            "froide.account",
-+            "froide.bounce",
-+            "froide.team",
-+            "froide.foisite",
-+            "froide.problem",
-+            "froide.accesstoken",
-+            "froide.proof",
-+            "froide.guide",
-+            "froide.comments",
-+            "froide.campaign",
-+            "froide.organization",
-+            "froide.upload",
-+            # Semi-external
-+            "filingcabinet",  # Later in template chain than froide.document
-+            # API
-+            "oauth2_provider",
-+            "rest_framework",
-+            "drf_spectacular",
-+            "drf_spectacular_sidecar",
-+            "django.forms",
-+        ]
-+    )
-+
-+    DATABASES = values.DatabaseURLValue("postgis://froide:froide@127.0.0.1:5432/froide")
-+    DEFAULT_AUTO_FIELD = "django.db.models.AutoField"
-+
-+    CACHES = {
-+        "default": {
-+            "BACKEND": "django.core.cache.backends.dummy.DummyCache",
-+        }
-+    }
-+
-+    CHANNEL_LAYERS = {"default": {"BACKEND": "channels.layers.InMemoryChannelLayer"}}
++++ b/froide_food/asgi.py
+@@ -0,0 +1,16 @@
++"""
++ASGI config for project project.
 +
-+    # ############# Site Configuration #########
++It exposes the ASGI callable as a module-level variable named ``application``.
 +
-+    # Make this unique, and don't share it with anybody.
-+    SECRET_KEY = "make_me_unique!!"
++For more information on this file, see
++https://docs.djangoproject.com/en/4.1/howto/deployment/asgi/
++"""
 +
-+    SITE_NAME = values.Value("Froide")
-+    SITE_LOGO = values.Value("")
-+    SITE_EMAIL = values.Value("info@froide.example.com")
-+    SITE_URL = values.Value("http://localhost:8000")
-+
-+    @property
-+    def MFA_DOMAIN(self):
-+        return self.SITE_URL.rsplit("/", 1)[1]
-+
-+    @property
-+    def MFA_SITE_TITLE(self):
-+        return self.SITE_NAME
-+
-+    # Valid TOTP windows before and after, see https://pyauth.github.io/pyotp/#pyotp.totp.TOTP.verify
-+    MFA_TOTP_VALID_WINDOW = 1
-+
-+    SITE_ID = values.IntegerValue(1)
-+
-+    ADMINS = (
-+        # ('Your Name', 'your_email@example.com'),
-+    )
-+
-+    MANAGERS = ADMINS
-+
-+    # instead of relying on user's `is_staff` attribute, you can also
-+    # specify a user group that should be considered as "crew"
-+    CREW_GROUP = None
-+
-+    INTERNAL_IPS = values.TupleValue(("127.0.0.1",))
++import os
 +
-+    # ############## PATHS ###############
++from django.core.asgi import get_asgi_application
++
++os.environ.setdefault("DJANGO_SETTINGS_MODULE", "froide_food.settings")
++
++application = get_asgi_application()
+diff --git a/froide_food/forms.py b/froide_food/forms.py
+index c31379c..c09631c 100644
+--- a/froide_food/forms.py
++++ b/froide_food/forms.py
+@@ -1,10 +1,36 @@
+ from django import forms
+ from django.utils import timezone
+ 
+-from froide.foirequest.models import FoiAttachment, FoiMessage, FoiRequest
++# from froide.foirequest.models import FoiAttachment, FoiMessage, FoiRequest
+ 
+ from .models import FoodSafetyReport, VenueRequestItem
+ 
++class _DummyQuerySet(list):
++    def all(self):
++        return self
++    def filter(self, *a, **kw):
++        return self
++    def none(self):
++        return self
++
++class _DummyManager:
++    def all(self):
++        return _DummyQuerySet()
++    def filter(self, *a, **kw):
++        return _DummyQuerySet()
++    def none(self):
++        return _DummyQuerySet()
++    def get(self, *a, **kw):
++        raise Exception("FoiAttachment ist gepatcht/deaktiviert")
++
++class FoiAttachment:
++    objects = _DummyManager()
++
++class FoiRequest():
++    objects = _DummyManager()
++
++class FoiMessage():
++    objects = _DummyManager()
+ 
+ class ReportForm(forms.Form):
+     reportdate = forms.DateField(required=False)
+diff --git a/froide_food/geocode.py b/froide_food/geocode.py
+index 26c1e7c..be71f3c 100644
+--- a/froide_food/geocode.py
++++ b/froide_food/geocode.py
+@@ -3,11 +3,14 @@ import re
+ 
+ from django.conf import settings
+ from django.contrib.gis.geos import Point
+-from froide.georegion.models import GeoRegion
++# from froide.georegion.models import GeoRegion
+ from geopy.geocoders import MapBox
+ 
+ logger = logging.getLogger()
+ 
++def GeoRegion():
++    return True
++
+ MAPBOX_API_KEY = settings.FROIDE_FOOD_CONFIG.get("api_key_geocode_mapbox")
+ PLZ_RE = re.compile(r"^(\d{5})$")
+ 
+diff --git a/froide_food/migrations/0001_initial.py b/froide_food/migrations/0001_initial.py
+index 5910bce..8324bc5 100644
+--- a/froide_food/migrations/0001_initial.py
++++ b/froide_food/migrations/0001_initial.py
+@@ -2,7 +2,6 @@
+ # Generated by Django 1.11.9 on 2018-04-05 14:26
+ from __future__ import unicode_literals
+ 
+-import django.db.models.deletion
+ from django.db import migrations, models
+ 
+ 
+@@ -10,10 +9,7 @@ class Migration(migrations.Migration):
+ 
+     initial = True
+ 
+-    dependencies = [
+-        ("publicbody", "0017_auto_20180313_0901"),
+-        ("foirequest", "0017_auto_20180405_1626"),
+-    ]
++    dependencies = []
+ 
+     operations = [
+         migrations.CreateModel(
+@@ -32,24 +28,6 @@ class Migration(migrations.Migration):
+                 ("name", models.CharField(max_length=1000)),
+                 ("context", models.JSONField(blank=True)),
+                 ("timestamp", models.DateTimeField(auto_now=True)),
+-                (
+-                    "foirequest",
+-                    models.ForeignKey(
+-                        blank=True,
+-                        null=True,
+-                        on_delete=django.db.models.deletion.SET_NULL,
+-                        to="foirequest.FoiRequest",
+-                    ),
+-                ),
+-                (
+-                    "publicbody",
+-                    models.ForeignKey(
+-                        blank=True,
+-                        null=True,
+-                        on_delete=django.db.models.deletion.SET_NULL,
+-                        to="publicbody.PublicBody",
+-                    ),
+-                ),
+             ],
+             options={
+                 "verbose_name": "Venue Request",
+diff --git a/froide_food/migrations/0003_venuerequestitem.py b/froide_food/migrations/0003_venuerequestitem.py
+index eb10122..2b7cbb4 100644
+--- a/froide_food/migrations/0003_venuerequestitem.py
++++ b/froide_food/migrations/0003_venuerequestitem.py
+@@ -10,8 +10,6 @@ from django.db import migrations, models
+ class Migration(migrations.Migration):
+ 
+     dependencies = [
+-        ("publicbody", "0019_foilaw_law_type"),
+-        ("foirequest", "0020_auto_20180605_1053"),
+         ("froide_food", "0002_auto_20180508_1613"),
+     ]
+ 
+@@ -29,24 +27,6 @@ class Migration(migrations.Migration):
+                     ),
+                 ),
+                 ("timestamp", models.DateTimeField(default=django.utils.timezone.now)),
+-                (
+-                    "foirequest",
+-                    models.ForeignKey(
+-                        blank=True,
+-                        null=True,
+-                        on_delete=django.db.models.deletion.SET_NULL,
+-                        to="foirequest.FoiRequest",
+-                    ),
+-                ),
+-                (
+-                    "publicbody",
+-                    models.ForeignKey(
+-                        blank=True,
+-                        null=True,
+-                        on_delete=django.db.models.deletion.SET_NULL,
+-                        to="publicbody.PublicBody",
+-                    ),
+-                ),
+                 (
+                     "venue",
+                     models.ForeignKey(
+diff --git a/froide_food/migrations/0004_auto_20180607_1618.py b/froide_food/migrations/0004_auto_20180607_1618.py
+index 6c42099..6cf0c75 100644
+--- a/froide_food/migrations/0004_auto_20180607_1618.py
++++ b/froide_food/migrations/0004_auto_20180607_1618.py
+@@ -5,25 +5,10 @@ from __future__ import unicode_literals
+ from django.db import migrations
+ 
+ 
+-def move_to_request_item(apps, schema_editor):
+-    VenueRequest = apps.get_model("froide_food", "VenueRequest")
+-    VenueRequestItem = apps.get_model("froide_food", "VenueRequestItem")
+-
+-    for venue in VenueRequest.objects.all():
+-        VenueRequestItem.objects.create(
+-            venue=venue,
+-            foirequest=venue.foirequest,
+-            timestamp=venue.timestamp,
+-            publicbody=venue.publicbody,
+-        )
+-
+-
+ class Migration(migrations.Migration):
+ 
+     dependencies = [
+         ("froide_food", "0003_venuerequestitem"),
+     ]
+ 
+-    operations = [
+-        migrations.RunPython(move_to_request_item),
+-    ]
++    operations = []
+diff --git a/froide_food/migrations/0005_auto_20180607_1628.py b/froide_food/migrations/0005_auto_20180607_1628.py
+index ca34cb9..6d09403 100644
+--- a/froide_food/migrations/0005_auto_20180607_1628.py
++++ b/froide_food/migrations/0005_auto_20180607_1628.py
+@@ -12,14 +12,6 @@ class Migration(migrations.Migration):
+     ]
+ 
+     operations = [
+-        migrations.RemoveField(
+-            model_name="venuerequest",
+-            name="foirequest",
+-        ),
+-        migrations.RemoveField(
+-            model_name="venuerequest",
+-            name="publicbody",
+-        ),
+         migrations.RemoveField(
+             model_name="venuerequest",
+             name="timestamp",
+diff --git a/froide_food/migrations/0007_auto_20180618_1217.py b/froide_food/migrations/0007_auto_20180618_1217.py
+index 4e2a6b1..7de8514 100644
+--- a/froide_food/migrations/0007_auto_20180618_1217.py
++++ b/froide_food/migrations/0007_auto_20180618_1217.py
+@@ -5,26 +5,10 @@ from __future__ import unicode_literals
+ from django.db import migrations
+ 
+ 
+-def store_last_status(apps, schema_editor):
+-    VenueRequest = apps.get_model("froide_food", "VenueRequest")
+-    VenueRequestItem = apps.get_model("froide_food", "VenueRequestItem")
+-
+-    for venue in VenueRequest.objects.all():
+-        vris = VenueRequestItem.objects.filter(venue=venue).order_by("-timestamp")
+-        if vris:
+-            vri = vris[0]
+-            venue.last_request = vri.timestamp
+-            if vri.foirequest:
+-                venue.last_status = vri.foirequest.status
+-            venue.save()
+-
+-
+ class Migration(migrations.Migration):
+ 
+     dependencies = [
+         ("froide_food", "0006_auto_20180612_1231"),
+     ]
+ 
+-    operations = [
+-        migrations.RunPython(store_last_status),
+-    ]
++    operations = []
+diff --git a/froide_food/migrations/0010_auto_20181008_1816.py b/froide_food/migrations/0010_auto_20181008_1816.py
+index c0ba15c..98134d1 100644
+--- a/froide_food/migrations/0010_auto_20181008_1816.py
++++ b/froide_food/migrations/0010_auto_20181008_1816.py
+@@ -5,26 +5,10 @@ from __future__ import unicode_literals
+ from django.db import migrations
+ 
+ 
+-def add_request_infos(apps, schema_editor):
+-    VenueRequest = apps.get_model("froide_food", "VenueRequest")
+-    VenueRequestItem = apps.get_model("froide_food", "VenueRequestItem")
+-
+-    for vr in VenueRequest.objects.all():
+-        vris = VenueRequestItem.objects.filter(venue=vr)
+-        if vris:
+-            vri = vris[0]
+-            vr.last_request = vri.foirequest.created_at
+-            vr.last_status = vri.foirequest.status
+-            vr.last_resolution = vri.foirequest.resolution
+-            vr.save()
+-
+-
+ class Migration(migrations.Migration):
+ 
+     dependencies = [
+         ("froide_food", "0009_venuerequest_last_resolution"),
+     ]
+ 
+-    operations = [
+-        migrations.RunPython(add_request_infos),
+-    ]
++    operations = []
+diff --git a/froide_food/migrations/0012_auto_20190603_1440.py b/froide_food/migrations/0012_auto_20190603_1440.py
+index ff52420..768504a 100644
+--- a/froide_food/migrations/0012_auto_20190603_1440.py
++++ b/froide_food/migrations/0012_auto_20190603_1440.py
+@@ -8,7 +8,6 @@ class Migration(migrations.Migration):
+ 
+     dependencies = [
+         ("django_amenities", "0001_initial"),
+-        ("foirequest", "0039_foirequest_team"),
+         ("froide_food", "0011_auto_20190109_1339"),
+     ]
+ 
+@@ -37,24 +36,6 @@ class Migration(migrations.Migration):
+                         to="django_amenities.Amenity",
+                     ),
+                 ),
+-                (
+-                    "attachment",
+-                    models.ForeignKey(
+-                        blank=True,
+-                        null=True,
+-                        on_delete=django.db.models.deletion.SET_NULL,
+-                        to="foirequest.FoiAttachment",
+-                    ),
+-                ),
+-                (
+-                    "message",
+-                    models.ForeignKey(
+-                        blank=True,
+-                        null=True,
+-                        on_delete=django.db.models.deletion.SET_NULL,
+-                        to="foirequest.FoiMessage",
+-                    ),
+-                ),
+             ],
+             options={
+                 "verbose_name": "food safety report",
+diff --git a/froide_food/migrations/0014_foodauthoritystatus.py b/froide_food/migrations/0014_foodauthoritystatus.py
+index f59e0e7..13f0db9 100644
+--- a/froide_food/migrations/0014_foodauthoritystatus.py
++++ b/froide_food/migrations/0014_foodauthoritystatus.py
+@@ -6,7 +6,6 @@ from django.db import migrations, models
+ class Migration(migrations.Migration):
+ 
+     dependencies = [
+-        ("publicbody", "0026_publicbody_wikidata_item"),
+         ("froide_food", "0013_foodsafetyreport_disgusting"),
+     ]
+ 
+@@ -26,7 +25,6 @@ class Migration(migrations.Migration):
+                 ("cooperative", models.BooleanField(default=False)),
+                 ("title", models.CharField(max_length=255)),
+                 ("description", models.TextField(blank=True)),
+-                ("publicbodies", models.ManyToManyField(to="publicbody.PublicBody")),
+             ],
+             options={
+                 "verbose_name": "food authority status",
+diff --git a/froide_food/models.py b/froide_food/models.py
+index f935332..d7d4d8c 100644
+--- a/froide_food/models.py
++++ b/froide_food/models.py
+@@ -6,12 +6,28 @@ from django.utils.translation import gettext_lazy as _
+ from dateutil.relativedelta import relativedelta
+ from django_amenities.models import Amenity
+ 
+-from froide.foirequest.models import FoiAttachment, FoiMessage, FoiRequest
+-from froide.publicbody.models import PublicBody
++# from froide.foirequest.models import FoiAttachment, FoiMessage, FoiRequest
++# from froide.publicbody.models import PublicBody
+ 
+ REPORT_ALLOWED_AGE = relativedelta(years=5)
+ 
+ 
++def FoiAttachment():
++    return True
++
++
++def FoiMessage():
++    return True
++
++
++def FoiRequest():
++    return True
++
++
++def PublicBody():
++    return True
++
++
+ class VenueRequest(models.Model):
+     ident = models.CharField(max_length=255, db_index=True)
+     name = models.CharField(max_length=1000)
+@@ -41,9 +57,9 @@ class VenueRequest(models.Model):
+         if vris:
+             vri = vris[0]
+             self.last_request = vri.timestamp
+-            if vri.foirequest:
+-                self.last_status = vri.foirequest.status
+-                self.last_resolution = vri.foirequest.resolution
++            # foirequest-Feld entfernt (froide.foirequest deaktiviert)
++            self.last_status = ""
++            self.last_resolution = ""
+             self.save()
+         else:
+             self.last_request = None
+@@ -107,12 +123,12 @@ class VenueRequestItem(models.Model):
+     )
+ 
+     timestamp = models.DateTimeField(default=timezone.now)
+-    foirequest = models.ForeignKey(
+-        FoiRequest, null=True, blank=True, on_delete=models.SET_NULL
+-    )
+-    publicbody = models.ForeignKey(
+-        PublicBody, null=True, blank=True, on_delete=models.SET_NULL
+-    )
++    # foirequest = models.ForeignKey(
++    #     FoiRequest, null=True, blank=True, on_delete=models.SET_NULL
++    # )
++    # publicbody = models.ForeignKey(
++    #     PublicBody, null=True, blank=True, on_delete=models.SET_NULL
++    # )
+     checked_date = models.DateTimeField(null=True, blank=True)
+ 
+     class Meta:
+@@ -124,29 +140,13 @@ class VenueRequestItem(models.Model):
+         return "%s %s" % (self.venue, self.timestamp)
+ 
+     def to_request(self):
+-        if not self.foirequest:
+-            return {
+-                "id": None,
+-                "url": "",
+-                "status": "",
+-                "resolution": "",
+-                "timestamp": None,
+-                "documents": [],
+-            }
+-        if self.foirequest.is_public():
+-            return {
+-                "id": self.foirequest.pk,
+-                "url": self.foirequest.get_absolute_url(),
+-                "status": self.foirequest.status,
+-                "resolution": self.foirequest.resolution,
+-                "timestamp": self.timestamp,
+-                "documents": [],
+-            }
++        # foirequest-Feld entfernt (froide.foirequest deaktiviert) -
++        # es gibt aktuell keine Anfrage-Anbindung mehr, daher immer Leerdaten.
+         return {
+             "id": None,
+             "url": "",
+-            "status": self.foirequest.status,
+-            "resolution": self.foirequest.resolution,
++            "status": "",
++            "resolution": "",
+             "timestamp": self.timestamp,
+             "documents": [],
+         }
+@@ -166,12 +166,12 @@ class FoodSafetyReport(models.Model):
+         VenueRequestItem, null=True, on_delete=models.SET_NULL
+     )
+ 
+-    message = models.ForeignKey(
+-        FoiMessage, null=True, blank=True, on_delete=models.SET_NULL
+-    )
+-    attachment = models.ForeignKey(
+-        FoiAttachment, null=True, blank=True, on_delete=models.SET_NULL
+-    )
++    # message = models.ForeignKey(
++    #     FoiMessage, null=True, blank=True, on_delete=models.SET_NULL
++    # )
++    # attachment = models.ForeignKey(
++    #     FoiAttachment, null=True, blank=True, on_delete=models.SET_NULL
++    # )
+     amenity = models.ForeignKey(
+         Amenity, null=True, blank=True, on_delete=models.SET_NULL
+     )
+@@ -191,7 +191,7 @@ class FoodSafetyReport(models.Model):
+ 
+ 
+ class FoodAuthorityStatus(models.Model):
+-    publicbodies = models.ManyToManyField(PublicBody)
++    # publicbodies = models.ManyToManyField(PublicBody)
+     cooperative = models.BooleanField(default=False)
+     title = models.CharField(max_length=255)
+     description = models.TextField(blank=True)
+diff --git a/froide_food/settings.py b/froide_food/settings.py
+new file mode 100644
+index 0000000..72d5643
+--- /dev/null
++++ b/froide_food/settings.py
+@@ -0,0 +1,243 @@
++"""
++Django settings for project project.
 +
-+    PROJECT_ROOT = Path(__file__).resolve().parent
-+    BASE_DIR = PROJECT_ROOT.parent
++Generated by 'django-admin startproject' using Django 4.1.6.
 +
-+    LOCALE_PATHS = [PROJECT_ROOT / "locale"]
++For more information on this file, see
++https://docs.djangoproject.com/en/4.1/topics/settings/
 +
-+    GEOIP_PATH = None
-+    GDAL_LIBRARY_PATH = os.environ.get("GDAL_LIBRARY_PATH")
-+    GEOS_LIBRARY_PATH = os.environ.get("GEOS_LIBRARY_PATH")
++For the full list of settings and their values, see
++https://docs.djangoproject.com/en/4.1/ref/settings/
++"""
 +
-+    # Absolute filesystem path to the directory that will hold user-uploaded files.
-+    # Example: "/home/media/media.lawrence.com/media/"
-+    MEDIA_ROOT = values.Value(BASE_DIR / "files")
++import os
++from pathlib import Path
 +
-+    # URL that handles the media served from MEDIA_ROOT. Make sure to use a
-+    # trailing slash.
-+    # Examples: "http://media.lawrence.com/media/", "http://example.com/media/"
-+    MEDIA_URL = values.Value("/files/")
++from django.utils.translation import gettext_lazy as _
 +
-+    # Sub path in MEDIA_ROOT that will hold FOI attachments
-+    FOI_MEDIA_PATH = values.Value("foi")
-+    FOI_MEDIA_TOKEN_EXPIRY = 2 * 60
-+    INTERNAL_MEDIA_PREFIX = values.Value("/protected/")
++# Build paths inside the project like this: BASE_DIR / 'subdir'.
++BASE_DIR = Path(__file__).resolve().parent.parent
++PROJECT_DIR = Path(__file__).resolve().parent
++
++# Quick-start development settings - unsuitable for production
++# See https://docs.djangoproject.com/en/4.1/howto/deployment/checklist/
++
++# SECURITY WARNING: keep the secret key used in production secret!
++SECRET_KEY = "django-insecure-8qh(ha_fw#3mc#y+rtd^se+e$-+n5%1o*d3%3p0d379q1zxypu"
++
++# SECURITY WARNING: don't run with debug turned on in production!
++DEBUG = True
++
++ALLOWED_HOSTS = []
++
++CORS_ALLOWED_ORIGINS = [
++    "https://static.frag-den-staat.de",
++]
++
++# Application definition
++
++INSTALLED_APPS = [
++    # "djangocms_admin_style",
++    "django.contrib.admin",
++    "django.contrib.auth",
++    "django.contrib.sites",
++    "django.contrib.contenttypes",
++    "django.contrib.sessions",
++    "django.contrib.messages",
++    "django.contrib.staticfiles",
++    "django.contrib.humanize",
++    "django.contrib.gis",
++    # Froide apps
++    # "froide_food.apps.FroideFoodConfig",
++    # "froide.georegion",
++    # "froide.publicbody",
++    # "froide.follow",
++    # "froide.organization",
++    # "froide.team",
++    # "froide.helper",
++    # "froide.account",
++    # "froide.document",
++    # "froide.campaign",
++    # "froide.foirequest",
++    # "froide.accesstoken",
++    # "froide.comments",
++    # Third party apps
++    # "easy_thumbnails",
++    # "filer",
++    # "sekizai",
++    "cms",
++    "djangocms_alias",
++    "menus",
++    "treebeard",
++    # "taggit",
++    # "tinymce",
++
++    "django_amenities",
++    # "filingcabinet",
++    # "oauth2_provider",
++    # "mfa",
++    "froide_food",
++    "sekizai",
++    "corsheaders",
++]
++
++MIDDLEWARE = [
++    "corsheaders.middleware.CorsMiddleware",
++    "django.middleware.security.SecurityMiddleware",
++    "django.middleware.locale.LocaleMiddleware",  # needs to be before CommonMiddleware
++    "django.contrib.sessions.middleware.SessionMiddleware",
++    "django.middleware.common.CommonMiddleware",
++    "django.middleware.csrf.CsrfViewMiddleware",
++    "django.contrib.auth.middleware.AuthenticationMiddleware",
++    "django.contrib.messages.middleware.MessageMiddleware",
++    "django.middleware.clickjacking.XFrameOptionsMiddleware",
++    "cms.middleware.user.CurrentUserMiddleware",
++    "cms.middleware.page.CurrentPageMiddleware",
++    "cms.middleware.toolbar.ToolbarMiddleware",
++    "cms.middleware.language.LanguageCookieMiddleware",
++]
++
++ROOT_URLCONF = "froide_food.urls"
++
++TEMPLATES = [
++    {
++        "BACKEND": "django.template.backends.django.DjangoTemplates",
++        "DIRS": [
++            PROJECT_DIR / "templates",
++        ],
++        "APP_DIRS": True,
++        "OPTIONS": {
++            "context_processors": [
++                "django.template.context_processors.debug",
++                "django.template.context_processors.request",
++                "django.contrib.auth.context_processors.auth",
++                "django.contrib.messages.context_processors.messages",
++                "sekizai.context_processors.sekizai",
++                "cms.context_processors.cms_settings",
++                "froide.helper.context_processors.site_settings",
++            ],
++        },
++    },
++]
 +
-+    # Absolute path to the directory static files should be collected to.
-+    # Don't put anything in this directory yourself; store your static files
-+    # in apps' "static/" subdirectories and in STATICFILES_DIRS.
-+    # Example: "/home/media/media.lawrence.com/static/"
-+    STATIC_ROOT = values.Value(BASE_DIR / "public")
++WSGI_APPLICATION = "froide_food.wsgi.application"
 +
-+    FRONTEND_BUILD_DIR = BASE_DIR / "build"
-+    FRONTEND_SERVER_URL = "http://localhost:5173/static/"
 +
-+    @property
-+    def FRONTEND_DEBUG(self):
-+        return self.DEBUG
++# Database
++# https://docs.djangoproject.com/en/4.1/ref/settings/#databases
 +
-+    # Additional locations of static files
++DATABASES = {
++    "default": {
++        "ENGINE": "django.contrib.gis.db.backends.postgis",  # Add 'postgresql_psycopg2', 'postgresql', 'mysql', 'sqlite3' or 'oracle'.
++        # "NAME": "fragdenstaat_de",
++        "NAME": "food",
++        "USER": "food",
++        "HOST": "/run/postgresql",
++    }
++}
++GDAL_LIBRARY_PATH = os.environ.get("GDAL_LIBRARY_PATH")
++GEOS_LIBRARY_PATH = os.environ.get("GEOS_LIBRARY_PATH")
 +
-+    @property
-+    def STATICFILES_DIRS(self):
-+        return [self.FRONTEND_BUILD_DIR, self.BASE_DIR / "froide" / "static"]
 +
-+    # ########## URLs #################
++# Password validation
++# https://docs.djangoproject.com/en/4.1/ref/settings/#auth-password-validators
 +
-+    ROOT_URLCONF = values.Value("froide.urls")
-+    ASGI_APPLICATION = "froide.routing.application"
++AUTH_PASSWORD_VALIDATORS = [
++    {
++        "NAME": "django.contrib.auth.password_validation.UserAttributeSimilarityValidator",
++    },
++    {
++        "NAME": "django.contrib.auth.password_validation.MinimumLengthValidator",
++    },
++    {
++        "NAME": "django.contrib.auth.password_validation.CommonPasswordValidator",
++    },
++    {
++        "NAME": "django.contrib.auth.password_validation.NumericPasswordValidator",
++    },
++]
 +
-+    # URL prefix for static files.
-+    # Example: "http://media.lawrence.com/static/"
 +
-+    # URL that handles the static files like app media.
-+    # Example: "http://media.lawrence.com"
-+    STATIC_URL = values.Value("/static/")
++# Internationalization
++# https://docs.djangoproject.com/en/4.1/topics/i18n/
 +
-+    # ## URLs that can be translated to a secret value
++LANGUAGE_CODE = "de"
++LANGUAGES = [("de", _("German"))]
 +
-+    SECRET_URLS = values.DictValue({"admin": "admin"})
 +
-+    # ######## Backends, Finders, Processors, Classes ####
++TIME_ZONE = "UTC"
 +
-+    AUTH_USER_MODEL = values.Value("account.User")
-+    AUTHENTICATION_BACKENDS = [
-+        "django.contrib.auth.backends.ModelBackend",
-+        "froide.foirequest.auth_backend.FoiRequestAuthBackend",
-+    ]
-+    PASSWORD_HASHERS = [
-+        "django.contrib.auth.hashers.PBKDF2PasswordHasher",
-+        "froide.account.hashers.PBKDF2WrappedSHA1PasswordHasher",
-+    ]
-+    MIN_PASSWORD_LENGTH = 9
-+    AUTH_PASSWORD_VALIDATORS = [
-+        {
-+            "NAME": "django.contrib.auth.password_validation.UserAttributeSimilarityValidator",
-+        },
-+        {
-+            "NAME": "django.contrib.auth.password_validation.MinimumLengthValidator",
-+            "OPTIONS": {
-+                "min_length": MIN_PASSWORD_LENGTH,
-+            },
-+        },
-+        {
-+            "NAME": "django.contrib.auth.password_validation.NumericPasswordValidator",
-+        },
-+    ]
-+
-+    # List of finder classes that know how to find static files in
-+    # various locations.
-+    STATICFILES_FINDERS = (
-+        "django.contrib.staticfiles.finders.FileSystemFinder",
-+        "django.contrib.staticfiles.finders.AppDirectoriesFinder",
-+    )
-+
-+    TEMPLATES = [
-+        {
-+            "BACKEND": "django.template.backends.django.DjangoTemplates",
-+            "DIRS": [
-+                PROJECT_ROOT / "templates",
-+            ],
-+            "OPTIONS": {
-+                "debug": values.BooleanValue(DEBUG),
-+                "loaders": [
-+                    "django.template.loaders.filesystem.Loader",
-+                    "django.template.loaders.app_directories.Loader",
-+                ],
-+                "context_processors": [
-+                    "django.template.context_processors.debug",
-+                    "django.template.context_processors.i18n",
-+                    "django.template.context_processors.media",
-+                    "django.template.context_processors.static",
-+                    "django.template.context_processors.request",
-+                    "django.contrib.auth.context_processors.auth",
-+                    "django.contrib.messages.context_processors.messages",
-+                    "froide.helper.context_processors.froide",
-+                    "froide.helper.context_processors.site_settings",
-+                    "froide.helper.context_processors.block_helper",
-+                ],
-+            },
-+        }
-+    ]
-+    FORM_RENDERER = "django.forms.renderers.TemplatesSetting"
-+
-+    MIDDLEWARE = [
-+        "django.contrib.sessions.middleware.SessionMiddleware",
-+        "django.middleware.locale.LocaleMiddleware",
-+        "django.middleware.common.CommonMiddleware",
-+        "django.middleware.csrf.CsrfViewMiddleware",
-+        "django.contrib.auth.middleware.AuthenticationMiddleware",
-+        "oauth2_provider.middleware.OAuth2TokenMiddleware",
-+        "django.contrib.messages.middleware.MessageMiddleware",
-+        "django.middleware.clickjacking.XFrameOptionsMiddleware",
-+    ]
-+
-+    X_FRAME_OPTIONS = "SAMEORIGIN"
-+
-+    COMMENTS_APP = "froide.comments"
-+
-+    # ######### I18N and L10N ##################
-+
-+    # Local time zone for this installation. Choices can be found here:
-+    # http://en.wikipedia.org/wiki/List_of_tz_zones_by_name
-+    # although not all choices may be available on all operating systems.
-+    # On Unix systems, a value of None will cause Django to use the same
-+    # timezone as the operating system.
-+    # If running in a Windows environment this must be set to the same as your
-+    # system time zone.
-+    TIME_ZONE = values.Value("Europe/Berlin")
-+    USE_TZ = values.BooleanValue(True)
-+
-+    # Language code for this installation. All choices can be found here:
-+    # http://www.i18nguy.com/unicode/language-identifiers.html
-+    LANGUAGE_CODE = values.Value("en")
-+    LANGUAGES = (
-+        ("en", _("English")),
-+        ("es", _("Spanish")),
-+        ("fi-fi", _("Finnish (Finland)")),
-+        ("de", _("German")),
-+        ("da-dk", _("Danish (Denmark)")),
-+        ("it", _("Italian")),
-+        ("pt", _("Portuguese")),
-+        ("sv-se", _("Swedish (Sweden)")),
-+        ("sv-fi", _("Swedish (Finland)")),
-+        ("zh-cn", _("Chinese (Simplified)")),
-+        ("zh-hk", _("Chinese (Traditional, Hong Kong)")),
-+    )
-+
-+    # If you set this to False, Django will make some optimizations so as not
-+    # to load the internationalization machinery.
-+    USE_I18N = values.BooleanValue(True)
-+
-+    DATE_FORMAT = values.Value("d. F Y")
-+    SHORT_DATE_FORMAT = values.Value("d.m.Y")
-+    DATE_INPUT_FORMATS = values.TupleValue(("%d.%m.%Y",))
-+    DATETIME_FORMAT = values.Value("N j, Y, P")
-+    SHORT_DATETIME_FORMAT = values.Value("d.m.Y H:i")
-+    DATETIME_INPUT_FORMATS = values.TupleValue(("%d.%m.%Y %H:%M",))
-+    TIME_FORMAT = values.Value("H:i")
-+    TIME_INPUT_FORMATS = values.TupleValue(("%H:%M:%S", "%H:%M"))
-+
-+    TAGGIT_CASE_INSENSITIVE = True
-+    TAGGIT_STRIP_UNICODE_WHEN_SLUGIFYING = True
-+
-+    HOLIDAYS = [
-+        (1, 1),  # New Year's Day
-+        (12, 25),  # Christmas
-+        (12, 26),  # Second day of Christmas
-+    ]
-+
-+    # Weekends are non-working days
-+    HOLIDAYS_WEEKENDS = True
-+
-+    # Calculates other holidays based on easter sunday
-+    HOLIDAYS_FOR_EASTER = (0, -2, 1, 39, 50, 60)
-+
-+    # ######## Logging ##########
-+
-+    # A sample logging configuration.
-+    LOGGING = {
-+        "version": 1,
-+        "disable_existing_loggers": True,
-+        "root": {
-+            "level": "WARNING",
-+            "handlers": [],
-+        },
-+        "filters": {
-+            "require_debug_false": {"()": "django.utils.log.RequireDebugFalse"}
-+        },
-+        "formatters": {
-+            "verbose": {
-+                "format": "%(levelname)s %(asctime)s %(module)s %(process)d %(thread)d %(message)s"
-+            },
-+        },
-+        "handlers": {
-+            "mail_admins": {
-+                "level": "ERROR",
-+                "filters": ["require_debug_false"],
-+                "class": "django.utils.log.AdminEmailHandler",
-+            },
-+            "console": {
-+                "level": "DEBUG",
-+                "class": "logging.StreamHandler",
-+            },
-+        },
-+        "loggers": {
-+            "froide": {
-+                "handlers": ["console"],
-+                "propagate": True,
-+                "level": "DEBUG",
-+            },
-+            "django.request": {
-+                "handlers": ["mail_admins"],
-+                "level": "ERROR",
-+                "propagate": True,
-+            },
-+            "django.db.backends": {
-+                "level": "ERROR",
-+                "handlers": ["console"],
-+                "propagate": False,
-+            },
-+        },
-+    }
++USE_I18N = True
 +
-+    # ######## Security ###########
++USE_TZ = True
 +
-+    CSRF_COOKIE_SECURE = False
-+    CSRF_FAILURE_VIEW = values.Value("froide.account.views.csrf_failure")
 +
-+    # Change this
-+    # ALLOWED_HOSTS = ()
-+    ALLOWED_REDIRECT_HOSTS = ()
++# Static files (CSS, JavaScript, Images)
++# https://docs.djangoproject.com/en/4.1/howto/static-files/
 +
-+    SESSION_COOKIE_AGE = values.IntegerValue(3628800)  # six weeks
-+    SESSION_COOKIE_HTTPONLY = True
-+    SESSION_COOKIE_SECURE = False
++STATIC_URL = "static/"
 +
-+    CSRF_COOKIE_SAMESITE = None
-+    SESSION_COOKIE_SAMESITE = None
++# Default primary key field type
++# https://docs.djangoproject.com/en/4.1/ref/settings/#default-auto-field
 +
-+    # ######## FilingCabinet Document ####
++DEFAULT_AUTO_FIELD = "django.db.models.BigAutoField"
++# AUTH_USER_MODEL = "account.User"
 +
-+    # FILINGCABINET_DOCUMENT_MODEL = 'document.Document'
-+    # FILINGCABINET_DOCUMENTCOLLECTION_MODEL = 'document.DocumentCollection'
++TAGGIT_CASE_INSENSITIVE = True
++TAGGIT_STRIP_UNICODE_WHEN_SLUGIFYING = True
 +
-+    FILINGCABINET_DOCUMENT_MODEL = "document.Document"
-+    FILINGCABINET_DOCUMENTCOLLECTION_MODEL = "document.DocumentCollection"
-+    FILINGCABINET_MEDIA_PUBLIC_PREFIX = "docs"
-+    FILINGCABINET_MEDIA_PRIVATE_PREFIX = "docs-private"
++LOGIN_URL = "admin:login"
++X_FRAME_OPTIONS = "SAMEORIGIN"
 +
-+    # ######## Celery #############
++# Django CMS
 +
-+    CELERY_BEAT_SCHEDULER = "django_celery_beat.schedulers:DatabaseScheduler"
++CMS_TEMPLATES = [
++    ("froide_food/site_base.html", "Site Base Template"),
++    ("froide_food/base.html", "Govplan base template"),
++]
 +
-+    # Attention: The following schedule will be synchronized to the database
-+    CELERY_BEAT_SCHEDULE = {
-+        "fetch-mail": {
-+            "task": "froide.foirequest.tasks.fetch_mail",
-+            "schedule": crontab(),
-+        },
-+        "check_mail_log": {
-+            "task": "froide.helper.tasks.check_mail_log",
-+            "schedule": crontab(),
-+        },
-+        "detect-asleep": {
-+            "task": "froide.foirequest.tasks.detect_asleep",
-+            "schedule": crontab(hour=0, minute=0),
-+        },
-+        "detect-overdue": {
-+            "task": "froide.foirequest.tasks.detect_overdue",
-+            "schedule": crontab(hour=0, minute=0),
-+        },
-+        "batch-update-foirequest": {
-+            "task": "froide.foirequest.tasks.batch_update_requester_task",
-+            "schedule": crontab(hour=0, minute=1),
-+        },
-+        "batch-update-followers": {
-+            "task": "froide.follow.tasks.batch_update",
-+            "schedule": crontab(hour=0, minute=1),
-+        },
-+        "classification-reminder": {
-+            "task": "froide.foirequest.tasks.classification_reminder",
-+            "schedule": crontab(hour=7, minute=0, day_of_week=6),
-+        },
-+        "bounce-checker": {
-+            "task": "froide.bounce.tasks.check_bounces",
-+            "schedule": crontab(hour=3, minute=0),
-+        },
-+        "account-maintenance": {
-+            "task": "froide.account.tasks.account_maintenance_task",
-+            "schedule": crontab(hour=4, minute=0),
-+        },
-+        "upload-maintenance": {
-+            "task": "froide.upload.tasks.remove_expired_uploads",
-+            "schedule": crontab(hour=3, minute=30),
-+        },
-+    }
++# Froide
 +
-+    CELERY_TASK_ALWAYS_EAGER = values.BooleanValue(True)
-+
-+    CELERY_TASK_ROUTES = {
-+        "froide.foirequest.tasks.fetch_mail": {"queue": "emailfetch"},
-+        "froide.foirequest.tasks.process_mail": {"queue": "email"},
-+        "djcelery_email_send_multiple": {"queue": "emailsend"},
-+        "froide.helper.tasks.search_*": {"queue": "searchindex"},
-+        "froide.foirequest.tasks.redact_attachment_task": {"queue": "redact"},
-+        "froide.foirequest.tasks.ocr_pdf_task": {"queue": "ocr"},
-+        "filingcabinet.tasks.*": {"queue": "document"},
-+        "froide.foirequest.tasks.convert_images_to_pdf_task": {"queue": "convert"},
-+        "froide.foirequest.tasks.convert_attachment_task": {"queue": "convert_office"},
-+    }
-+    CELERY_TIMEZONE = "UTC"
-+    # We need to serialize email data as binary
-+    # which doesn't work well in JSON
-+    CELERY_TASK_SERIALIZER = "pickle"
-+    CELERY_RESULT_SERIALIZER = "pickle"
-+    CELERY_ACCEPT_CONTENT = ["application/json", "pickle"]
++SITE_ID = 1
++SITE_NAME = "GovPlan"
++SITE_URL = "http://localhost:8000"
++SITE_EMAIL = "info@example.com"
++SITE_LOGO = ""
 +
-+    CELERY_EMAIL_TASK_CONFIG = {"queue": "emailsend"}
-+    CELERY_EMAIL_BACKEND = "froide.foirequest.smtp.EmailBackend"
-+    EMAIL_BULK_QUEUE = "emailsend_bulk"
++FROIDE_CONFIG = {
++    "bounce_enabled": False,
++    "bounce_format": "bounce+{token}@example.com",
++    "bounce_max_age": 60 * 60 * 24 * 14,  # 14 days
++    "unsubscribe_enabled": False,
++    "unsubscribe_format": "unsub+{token}@example.com",
++}
 +
-+    # Monitoring
++ELASTICSEARCH_INDEX_PREFIX = "govplan"
++CMS_CONFIRM_VERSION4 = True
 +
-+    CELERY_WORKER_SEND_TASK_EVENTS = values.BooleanValue(False)
-+    CELERY_TASK_SEND_SENT_EVENT = values.BooleanValue(False)
++# Govplan settings
 +
-+    # ######## Search ###########
++GOVPLAN_NAME = "GovPlan"
++GOVPLAN_ENABLE_FOIREQUEST = False
 +
-+    ELASTICSEARCH_INDEX_PREFIX = "froide"
-+    ELASTICSEARCH_HOST = values.Value("localhost")
-+    ELASTICSEARCH_DSL = {
-+        "default": {"hosts": "http://%s:9200" % ELASTICSEARCH_HOST},
-+    }
-+    ELASTICSEARCH_DSL_SIGNAL_PROCESSOR = (
-+        "django_elasticsearch_dsl.signals.RealTimeSignalProcessor"
-+    )
-+
-+    # ######### API #########
-+
-+    # Do not include xml by default, so lxml doesn't need to be present
-+    TASTYPIE_DEFAULT_FORMATS = ["json"]
-+
-+    def is_pkce_required(client_id):
-+        from froide.account.models import Application
-+
-+        # Require PKCE only for public clients
-+        return Application.objects.filter(
-+            client_id=client_id, client_type=Application.CLIENT_PUBLIC
-+        ).exists()
-+
-+    OAUTH2_PROVIDER = {
-+        "SCOPES": {
-+            "read:user": _("Access to user status"),
-+            "read:profile": _("Read user profile information"),
-+            "read:email": _("Read user email"),
-+            "read:request": _("Read your (private) requests"),
-+            "make:request": _("Make requests on your behalf"),
-+            "write:request": _("Edit requests"),
-+            "write:message": _("Add and edit messages"),
-+            "write:attachment": _("Add and edit attachments"),
-+            "follow:request": _("Follow/Unfollow requests"),
-+            "read:document": _("Read your (private) documents"),
-+        },
-+        "PKCE_REQUIRED": is_pkce_required,
-+        "REFRESH_TOKEN_EXPIRE_SECONDS": 60 * 60 * 24 * 180,  # half a year
-+    }
-+    OAUTH2_PROVIDER_APPLICATION_MODEL = "account.Application"
-+
-+    LOGIN_URL = "account-login"
-+
-+    REST_FRAMEWORK = {
-+        "DEFAULT_AUTHENTICATION_CLASSES": (
-+            "oauth2_provider.contrib.rest_framework.OAuth2Authentication",
-+            "rest_framework.authentication.SessionAuthentication",
-+        ),
-+        "DEFAULT_PERMISSION_CLASSES": (
-+            "rest_framework.permissions.IsAuthenticatedOrReadOnly",
-+        ),
-+        "DEFAULT_PAGINATION_CLASS": "froide.helper.api_utils.CustomLimitOffsetPagination",
-+        "PAGE_SIZE": 50,
-+        "DEFAULT_FILTER_BACKENDS": (
-+            "django_filters.rest_framework.DjangoFilterBackend",
-+        ),
-+        "DEFAULT_RENDERER_CLASSES": (
-+            "rest_framework.renderers.JSONRenderer",
-+            "froide.helper.api_renderers.CustomPaginatedCSVRenderer",
-+            "rest_framework.renderers.BrowsableAPIRenderer",
-+        ),
-+        "DEFAULT_SCHEMA_CLASS": "drf_spectacular.openapi.AutoSchema",
-+    }
++@property
++def MFA_DOMAIN(self):
++    return self.SITE_URL.rsplit("/", 1)[1]
 +
-+    # ######### Froide settings ########
-+
-+    FROIDE_CONFIG = {
-+        "spam_protection": True,
-+        "user_can_hide_web": True,
-+        "public_body_officials_public": True,
-+        "public_body_officials_email_public": False,
-+        "request_public_after_due_days": 14,
-+        "payment_possible": True,
-+        "currency": "Euro",
-+        "default_law": 1,
-+        "search_engine_query": "http://www.google.de/search?as_q=%(query)s&as_epq=&as_oq=&as_eq=&hl=en&lr=&cr=&as_ft=i&as_filetype=&as_qdr=all&as_occt=any&as_dt=i&as_sitesearch=%(domain)s&as_rights=&safe=images",
-+        "greetings": [rec(r"Dear (?:Mr\.?|Mr?s\.? .*?)")],
-+        "redact_salutation": r"(?:Mr\.?|Mr?s\.?)",
-+        "custom_replacements": [],
-+        "closings": [rec(r"Sincerely yours,?")],
-+        "public_body_boosts": {},
-+        "autocomplete_body_boosts": {},
-+        "read_receipt": False,
-+        "delivery_receipt": False,
-+        "dsn": False,
-+        "target_countries": None,
-+        "suspicious_asn_provider_list": None,
-+        "request_throttle": None,  # Set to [(15, 7 * 24 * 60 * 60),] for 15 requests in 7 days
-+        "message_throttle": [
-+            (2, 5 * 60),  # X messages in X seconds
-+            (6, 6 * 60 * 60),
-+            (8, 24 * 60 * 60),
-+        ],
-+        "allow_pseudonym": False,
-+        "doc_conversion_binary": None,  # replace with libreoffice instance
-+        "doc_conversion_call_func": None,  # see settings_test for use
-+        "content_urls": {
-+            "terms": "/terms/",
-+            "privary": "/privacy/",
-+            "about": "/about/",
-+            "help": "/help/",
-+            "throttled": "/help/",
-+            # TODO english?
-+            "help_postupload_redaction": "/hilfe/plain/funktionen-der-plattform/schwaerzungen-durchfuehren/",
-+            "help_attachments_management": "/hilfe/plain/funktionen-der-plattform/anhange-verwalten/",
-+        },
-+        "mobile_app_install_url": None,  # TODO
-+        "mobile_app_content_url": None,
-+        "moderation_triggers": [
-+            {
-+                "name": "nonfoi",
-+                "label": _("Non-FOI"),
-+                "icon": "fa-ban",
-+                "applied_if_actions_applied": [0],
-+                "actions": [
-+                    ("froide.foirequest.moderation.MarkNonFOI",),
-+                    (
-+                        "froide.foirequest.moderation.SendUserEmail",
-+                        "foirequest/emails/non_foi",
-+                    ),
-+                ],
-+            },
-+            {
-+                "name": "depublish",
-+                "label": _("Give warning"),
-+                "icon": "fa-minus-circle",
-+                "actions": [
-+                    ("froide.foirequest.moderation.Depublish",),
-+                ],
-+            },
-+        ],
-+        "message_handlers": {
-+            "email": "froide.foirequest.message_handlers.EmailMessageHandler"
-+        },
-+        "recipient_blocklist_regex": None,
-+        "max_attachment_size": 1024 * 1024 * 10,  # 10 MB
-+        "bounce_enabled": False,
-+        "bounce_max_age": 60 * 60 * 24 * 14,  # 14 days
-+        "bounce_format": "bounce+{token}@example.com",
-+        "unsubscribe_enabled": False,
-+        "unsubscribe_format": "unsub+{token}@example.com",
-+        "auto_reply_subject_regex": rec("^(Auto-?Reply|Out of office)"),
-+        "auto_reply_email_regex": rec("^auto(reply|responder)@"),
-+        "hide_content_funcs": [],
-+        "filter_georegion_kinds": [
-+            "state",
-+            "admin_district",
-+            "district",
-+            "admin_cooperation",
-+            "municipality",
-+            "borought",
-+        ],
-+        "non_meaningful_subject_regex": [
-+            r"^(foi[- ])?request$",
-+            r"^documents?$",
-+            r"^information$",
-+        ],
-+        "address_regex": None,
-+    }
++@property
++def MFA_SITE_TITLE(self):
++    return self.SITE_NAME
 +
-+    TESSERACT_DATA_PATH = values.Value("/usr/local/share/tessdata")
-+    # allow override of settings.LANGUAGE_CODE for Tesseract
-+    TESSERACT_LANGUAGE = None
-+
-+    # ###### Email ##############
-+
-+    # Django settings
-+
-+    EMAIL_BACKEND = "django.core.mail.backends.console.EmailBackend"
-+    EMAIL_SUBJECT_PREFIX = values.Value("[Froide] ")
-+    SERVER_EMAIL = values.Value("error@example.com")
-+    DEFAULT_FROM_EMAIL = values.Value("info@example.com")
-+
-+    # Official Notification Mail goes through
-+    # the normal Django SMTP Backend
-+    EMAIL_HOST = values.Value("")
-+    EMAIL_PORT = values.IntegerValue(587)
-+    EMAIL_HOST_USER = values.Value("")
-+    EMAIL_HOST_PASSWORD = values.Value("")
-+    EMAIL_USE_TLS = values.BooleanValue(True)
-+
-+    # Froide special case settings
-+    # IMAP settings for fetching mail
-+    FOI_EMAIL_PORT_IMAP = values.IntegerValue(993)
-+    FOI_EMAIL_HOST_IMAP = values.Value("imap.example.com")
-+    FOI_EMAIL_ACCOUNT_NAME = values.Value("foi@example.com")
-+    FOI_EMAIL_ACCOUNT_PASSWORD = values.Value("")
-+    FOI_EMAIL_USE_SSL = values.BooleanValue(True)
-+
-+    # SMTP settings for sending FoI mail
-+    FOI_EMAIL_HOST_USER = values.Value(FOI_EMAIL_ACCOUNT_NAME)
-+    FOI_EMAIL_HOST_FROM = values.Value(FOI_EMAIL_HOST_USER)
-+    FOI_EMAIL_HOST_PASSWORD = values.Value(FOI_EMAIL_ACCOUNT_PASSWORD)
-+    FOI_EMAIL_HOST = values.Value("smtp.example.com")
-+    FOI_EMAIL_PORT = values.IntegerValue(587)
-+    FOI_EMAIL_USE_TLS = values.BooleanValue(True)
-+
-+    # The FoI Mail can use a different account
-+    FOI_EMAIL_DOMAIN = values.Value("example.com")
-+    # For generating email Message-Id
-+    FOI_MAIL_SERVER_HOST = values.Value("mail.example.com")
-+
-+    FOI_EMAIL_TEMPLATE = None
-+    # Example:
-+    # FOI_EMAIL_TEMPLATE = lambda user_name, secret: "{username}.{secret}@{domain}" % (user_name, secret, FOI_EMAIL_DOMAIN)
-+
-+    # Is the message you can send from fixed
-+    # or can you send from any address you like?
-+    FOI_EMAIL_FIXED_FROM_ADDRESS = values.BooleanValue(True)
-+
-+    BOUNCE_EMAIL_HOST_IMAP = values.Value("")
-+    BOUNCE_EMAIL_PORT_IMAP = values.Value(143)
-+    BOUNCE_EMAIL_ACCOUNT_NAME = values.Value("")
-+    BOUNCE_EMAIL_ACCOUNT_PASSWORD = values.Value("")
-+    BOUNCE_EMAIL_USE_SSL = values.Value(False)
-+
-+    UNSUBSCRIBE_EMAIL_HOST_IMAP = values.Value("")
-+    UNSUBSCRIBE_EMAIL_PORT_IMAP = values.Value(143)
-+    UNSUBSCRIBE_EMAIL_ACCOUNT_NAME = values.Value("")
-+    UNSUBSCRIBE_EMAIL_ACCOUNT_PASSWORD = values.Value("")
-+    UNSUBSCRIBE_EMAIL_USE_SSL = values.Value(False)
-+
-+    SPECTACULAR_SETTINGS = {
-+        "SWAGGER_UI_DIST": "SIDECAR",
-+        "SWAGGER_UI_FAVICON_HREF": "SIDECAR",
-+        "REDOC_DIST": "SIDECAR",
-+    }
++MIN_PASSWORD_LENGTH = 9
 +
-+    FORMS_URLFIELD_ASSUME_HTTPS = True
-+
-+
-+class Dev(Base):
-+    pass
-+
-+
-+class TestBase(Base):
-+    DEBUG = False
-+
-+    PASSWORD_HASHERS = [
-+        "django.contrib.auth.hashers.MD5PasswordHasher",
-+    ]
-+
-+    ELASTICSEARCH_DSL_SIGNAL_PROCESSOR = (
-+        "django_elasticsearch_dsl.signals.BaseSignalProcessor"
-+    )
-+
-+    @property
-+    def TEMPLATES(self):
-+        TEMP = super().TEMPLATES
-+        TEMP[0]["OPTIONS"]["debug"] = True
-+        return TEMP
-+
-+    def _fake_convert_pdf(self, infile, outpath):
-+        _, filename = os.path.split(infile)
-+        name, ext = filename.rsplit(".", 1)
-+        output = os.path.join(outpath, "%s.pdf" % name)
-+        args = ["cp", infile, output]
-+        return args, output
-+
-+    @property
-+    def FROIDE_CONFIG(self):
-+        config = dict(super().FROIDE_CONFIG)
-+        config.update(
-+            {
-+                "spam_protection": False,
-+                "doc_conversion_call_func": self._fake_convert_pdf,
-+                "default_law": 10000,
-+                "greetings": [
-+                    rec(r"Dear ((?:Mr\.?|Ms\.?) .*),?"),
-+                    rec(r"Sehr geehrter? ((Herr|Frau) .*),?"),
-+                ],
-+                "closings": [
-+                    rec(r"Sincerely yours,?"),
-+                    rec(r"Mit freundlichen Grüßen"),
-+                ],
-+                "public_body_officials_public": False,
-+            }
-+        )
-+        return config
-+
-+    @property
-+    def MEDIA_ROOT(self):
-+        return super().PROJECT_ROOT / "tests" / "testdata"
-+
-+    ALLOWED_HOSTS = ("localhost", "testserver")
-+
-+    ELASTICSEARCH_INDEX_PREFIX = "froide_test"
-+
-+    MESSAGE_STORAGE = "django.contrib.messages.storage.cookie.CookieStorage"
-+    CACHES = {
-+        "default": {
-+            "BACKEND": "django.core.cache.backends.locmem.LocMemCache",
-+            "LOCATION": "unique-snowflake",
-+        }
-+    }
++FROIDE_FOOD_CONFIG = {
++    "api_key_google": os.environ.get("GOOGLE_PLACES_API_KEY"),
++    "api_key_geocode_here": os.environ.get("HERE_GEOCODE_API_KEY"),
++    "api_key_geocode_mapbox": os.environ.get("MAPBOX_API_KEY"),
++    "api_key_yelp": os.environ.get("YELP_API_KEY", ""),
++    "api_key_foursquare": os.environ.get("FOURSQUARE_API_KEY"),
++}
 +
-+    TEST_SELENIUM_DRIVER = values.Value("chrome_headless")
-+
-+    SECRET_URLS = values.DictValue(
-+        {
-+            "admin": "admin",
-+        }
-+    )
-+
-+    EMAIL_BACKEND = "django.core.mail.backends.console.EmailBackend"
-+    DEFAULT_FROM_EMAIL = "info@example.com"
-+
-+    FOI_EMAIL_DOMAIN = "fragdenstaat.de"
-+
-+    CELERY_TASK_ALWAYS_EAGER = True
-+    CELERY_TASK_EAGER_PROPAGATES = True
-+
-+    MIDDLEWARE = [
-+        "django.contrib.sessions.middleware.SessionMiddleware",
-+        "django.middleware.locale.LocaleMiddleware",
-+        "django.middleware.common.CommonMiddleware",
-+        "django.middleware.csrf.CsrfViewMiddleware",
-+        "django.contrib.auth.middleware.AuthenticationMiddleware",
-+        "django.contrib.messages.middleware.MessageMiddleware",
-+    ]
-+    FROIDE_CSRF_MIDDLEWARE = "django.middleware.csrf.CsrfViewMiddleware"
-+
-+
-+class Test(TestBase):
-+    pass
-+
-+
-+class German(object):
-+    LANGUAGE_CODE = "de"
-+    LANGUAGES = (("de", _("German")),)
-+
-+    DATE_FORMAT = "d. F Y"
-+    SHORT_DATE_FORMAT = "d.m.Y"
-+    DATE_INPUT_FORMATS = ("%d.%m.%Y",)
-+    DATETIME_FORMAT = "j. F Y, H:i"
-+    SHORT_DATETIME_FORMAT = "d.m.Y H:i"
-+    DATETIME_INPUT_FORMATS = ("%d.%m.%Y %H:%M",)
-+    TIME_FORMAT = "H:i"
-+    TIME_INPUT_FORMATS = (
-+        "%H:%M:%S",
-+        "%H:%M",
-+    )
-+    SLUGIFY_REPLACEMENTS = (
-+        ("Ä", "Ae"),
-+        ("ä", "ae"),
-+        ("Ö", "Oe"),
-+        ("ö", "oe"),
-+        ("Ü", "Ue"),
-+        ("ü", "ue"),
-+        ("ß", "ss"),
-+    )
-+
-+    # Holidays Germany
-+    HOLIDAYS = [
-+        (1, 1),  # New Year's Day
-+        (5, 1),  # Labour Day
-+        (10, 3),  # Day of German reunification
-+        (12, 25),  # Christmas
-+        (12, 26),  # Second day of Christmas
-+    ]
-+
-+    # Weekends are non-working days
-+    HOLIDAYS_WEEKENDS = True
-+
-+    # Calculates other holidays based on easter sunday
-+    HOLIDAYS_FOR_EASTER = (0, -2, 1, 39, 50, 60)
-+
-+    @property
-+    def FROIDE_CONFIG(self):
-+        german_config = dict(super().FROIDE_CONFIG)
-+        german_config.update(
-+            {
-+                "payment_possible": True,
-+                "currency": "Euro",
-+                "public_body_boosts": {
-+                    "Oberste Bundesbeh\xf6rde": 1.9,
-+                    "Obere Bundesbeh\xf6rde": 1.1,
-+                    "Ministerium": 1.8,
-+                    "Senatsverwaltung": 1.8,
-+                    "Kommunalverwaltung": 1.7,
-+                    "Andere": 0.8,
-+                },
-+                "autocomplete_body_boosts": {"Bund": 1.5},
-+                "greetings": [
-+                    rec(r"Sehr geehrt(er? (?:Herr|Frau)(?: ?Dr\.?)?(?: ?Prof\.?)? .*)")
-+                ],
-+                "redact_salutation": r"(?:er?\s+)?(?:Herr|Frau)",
-+                "closings": [
-+                    rec(r"Mit freundlichen Gr\xfc\xdfen,?"),
-+                    rec(r"Mit den besten Grüßen,?"),
-+                ],
-+            }
-+        )
-+        return german_config
-+
-+
-+class Production(Base):
-+    DEBUG = False
-+
-+    @property
-+    def TEMPLATES(self):
-+        TEMP = super().TEMPLATES
-+        TEMP[0]["OPTIONS"]["debug"] = False
-+        return TEMP
-+
-+    ALLOWED_HOSTS = values.TupleValue(("example.com",))
-+    CELERY_TASK_ALWAYS_EAGER = values.BooleanValue(False)
-+    STATICFILES_STORAGE = (
-+        "django.contrib.staticfiles.storage.ManifestStaticFilesStorage"
-+    )
-+
-+
-+class SSLSite(object):
-+    SECURE_PROXY_SSL_HEADER = ("HTTP_X_FORWARDED_PROTOCOL", "https")
-+    CSRF_COOKIE_SECURE = True
-+    SESSION_COOKIE_SECURE = True
-+    LANGUAGE_COOKIE_SECURE = True
-+
-+
-+def os_env(name):
-+    return os.environ.get(name)
-+
-+
-+try:
-+    from .local_settings import *  # noqa
-+except ImportError:
-+    pass
++STATIC_ROOT = "/var/lib/froide-food/static"
 +
++CORS_ALLOW_ALL_ORIGINS = True
+diff --git a/froide_food/templates/_frontend.html b/froide_food/templates/_frontend.html
+new file mode 100644
+index 0000000..4cb2bfd
+--- /dev/null
++++ b/froide_food/templates/_frontend.html
+@@ -0,0 +1,2 @@
++{% load frontendbuild %}
++{% addfrontendbuild entry_point %}
+diff --git a/froide_food/templates/froide_food/_frontend.html b/froide_food/templates/froide_food/_frontend.html
+new file mode 100644
+index 0000000..8b9977e
+--- /dev/null
++++ b/froide_food/templates/froide_food/_frontend.html
+@@ -0,0 +1,3 @@
++{% load frontendbuild %}
++{% addfrontendbuild entry_point %}:w
++
+diff --git a/froide_food/templates/froide_food/base.html b/froide_food/templates/froide_food/base.html
+index bce32e1..bb24b86 100644
+--- a/froide_food/templates/froide_food/base.html
++++ b/froide_food/templates/froide_food/base.html
+@@ -1,4 +1,4 @@
+-{% extends CMS_TEMPLATE %}
++{% extends "froide_food/site_base.html" %}
+ 
+ {% load djangocms_alias_tags %}
+ 
+diff --git a/froide_food/templates/froide_food/index.html b/froide_food/templates/froide_food/index.html
+index a36325a..fb9679d 100644
+--- a/froide_food/templates/froide_food/index.html
++++ b/froide_food/templates/froide_food/index.html
+@@ -31,6 +31,12 @@
+ <link href="{% static 'food/icons/splashscreens/ipadpro3_splash.png' %}" media="(device-width: 834px) and (device-height: 1194px) and (-webkit-device-pixel-ratio: 2)" rel="apple-touch-startup-image" />
+ <link href="{% static 'food/icons/splashscreens/ipadpro2_splash.png' %}" media="(device-width: 1024px) and (device-height: 1366px) and (-webkit-device-pixel-ratio: 2)" rel="apple-touch-startup-image" />
+ 
++<link rel="stylesheet" type="text/css" href="{% static 'css/vue3-slide-up-down.7b943679edfb.css' %}"/>
++<link rel="stylesheet" type="text/css" href="{% static 'css/user-confirmation.63dd3c897485.css' %}"/>
++<link rel="stylesheet" type="text/css" href="{% static 'css/food.de35947dd876.css' %}"/>
++<link rel="stylesheet" type="text/css" href="{% static 'css/main.b8a88f56256b.css' %}"/>
++
++
+ {# Schema.org markup for Google+ #}
+ <meta itemprop="name" content="Topf Secret - Hygienekontrollen anfragen">
+ 
+@@ -68,6 +74,16 @@
+     </div>
+   </food-map>
+ 
++              <script type="module" src="{% static 'food.js' %}" crossorigin="anonymous"></script>
++
++            <script type="module" src="{% static 'main.js' %}" crossorigin="anonymous"></script>
++            
++
++<link rel="stylesheet" type="text/css" href="{% static 'css/vue3-slide-up-down.7b943679edfb.css' %}"/>
++<link rel="stylesheet" type="text/css" href="{% static 'css/user-confirmation.63dd3c897485.css' %}"/>
++<link rel="stylesheet" type="text/css" href="{% static 'css/food.de35947dd876.css' %}"/>
++<link rel="stylesheet" type="text/css" href="{% static 'css/main.b8a88f56256b.css' %}"/>
++
+   {% include "_frontend.html" with entry_point="food.js" %}
+ 
+ {% endblock %}
+diff --git a/froide_food/templates/froide_food/site_base.html b/froide_food/templates/froide_food/site_base.html
+new file mode 100644
+index 0000000..174c626
+--- /dev/null
++++ b/froide_food/templates/froide_food/site_base.html
+@@ -0,0 +1,14 @@
++{% load cms_tags sekizai_tags static %}
++<!DOCTYPE html>
++<html lang="de">
++<head>
++    <meta charset="utf-8">
++    <title>{% block title %}GovPlan{% endblock %}</title>
++    {% render_block "css" %}
++</head>
++<body>
++    {% cms_toolbar %}
++    {% block body %}{% endblock %}
++    {% render_block "js" %}
++</body>
++</html>
+diff --git a/froide_food/templatetags/frontendbuild.py b/froide_food/templatetags/frontendbuild.py
+new file mode 100644
+index 0000000..3027cab
+--- /dev/null
++++ b/froide_food/templatetags/frontendbuild.py
+@@ -0,0 +1,13 @@
++from django import template
++
++register = template.Library()
++
++
++@register.simple_tag
++def addfrontendbuild(entry_point):
++    """
++    Stub für froide.helper's addfrontendbuild-Tag.
++    froide.helper ist deaktiviert; das Frontend-Bundle (Webpack/Vite-Manifest)
++    wird hier nicht eingebunden. Gibt aktuell nichts aus.
++    """
++    return ""
+diff --git a/froide_food/utils.py b/froide_food/utils.py
+index 4a83c66..8a43530 100644
+--- a/froide_food/utils.py
++++ b/froide_food/utils.py
+@@ -8,22 +8,40 @@ from django.contrib.gis.geos import Point
+ from django.db.models import Exists, OuterRef, Q
+ from django.urls import reverse
+ from django.utils import timezone
+-from filingcabinet import get_document_model
++# from filingcabinet import get_document_model
+ 
+ try:
+     from django.contrib.gis.geoip2 import GeoIP2
+ except ImportError:
+     GeoIP2 = None
+ 
+-from froide.foirequest.models import FoiRequest
+-from froide.georegion.models import GeoRegion
+-from froide.helper.utils import get_client_ip
+-from froide.publicbody.models import PublicBody
++# from froide.foirequest.models import FoiRequest
++# from froide.georegion.models import GeoRegion
++# from froide.helper.utils import get_client_ip
++# from froide.publicbody.models import PublicBody
+ from geopy.distance import distance as geopy_distance
+ 
+ from .geocode import geocode
+ from .models import VenueRequest, VenueRequestItem
+ 
++def get_document_model():
++    return True
++
++def FoiEvent():
++    return True
++
++def FoiRequest():
++    return True
++
++def GeoRegion():
++    return True
++
++def get_client_ip(request):
++    return True
++
++def PublicBody():
++    return True
++
+ Document = get_document_model()
+ 
+ TIME_PERIOD = timedelta(days=90)
+@@ -375,7 +393,7 @@ def names_similar(name_1, name_2, threshold=0.7):
+ 
+ 
+ def depublish_old_reports():
+-    from froide.foirequest.models import FoiEvent
++    # from froide.foirequest.models import FoiEvent
+ 
+     from .models import FoodSafetyReport
+ 
+diff --git a/froide_food/venue_providers/base.py b/froide_food/venue_providers/base.py
+index 2da3444..f9786ee 100644
+--- a/froide_food/venue_providers/base.py
++++ b/froide_food/venue_providers/base.py
+@@ -4,12 +4,17 @@ from django.contrib.gis.geos import Point
+ from django.contrib.gis.measure import D
+ from django.db.models import Prefetch
+ 
+-from froide.foirequest.models import FoiAttachment
+-from froide.georegion.models import GeoRegion
++# from froide.foirequest.models import FoiAttachment
++# from froide.georegion.models import GeoRegion
+ 
+ from ..models import VenueRequest, VenueRequestItem
+ from ..utils import get_city, is_address_bad
+ 
++def FoiAttachment():
++    return True
++
++def GeoRegion():
++    return True
+ 
+ class VenueProviderException(Exception):
+     pass
+diff --git a/froide_food/views.py b/froide_food/views.py
+index 6709742..6de211b 100644
+--- a/froide_food/views.py
++++ b/froide_food/views.py
+@@ -12,9 +12,9 @@ from django.urls import reverse
+ from django.utils import timezone
+ from django.views.decorators.clickjacking import xframe_options_exempt
+ 
+-from froide.foirequest.views import MakeRequestView
+-from froide.georegion.models import GeoRegion
+-from froide.helper.utils import get_redirect, is_ajax, render_403
++# from froide.foirequest.views import MakeRequestView
++# from froide.georegion.models import GeoRegion
++# from froide.helper.utils import get_redirect, is_ajax, render_403
+ 
+ from .forms import ReportForm
+ from .models import VenueRequest, VenueRequestItem
+@@ -42,17 +42,19 @@ def get_food_map_config(request, embed):
+         # "swUrl": reverse("food-service_worker"),
+     }
+ 
++def MakeRequestView(test):
++    return True
+ 
+-def index(request, base_template="froide_food/base.html", embed=False):
+-
+-    fake_make_request_view = MakeRequestView(request=request)
++def GeoRegion():
++    return True
+ 
++def index(request, base_template="froide_food/base.html", embed=False):
+     context = {
+         "base_template": base_template,
+         "config": json.dumps(get_food_map_config(request, embed)),
+-        "request_form": fake_make_request_view.get_form(),
+-        "user_form": fake_make_request_view.get_user_form(),
+-        "request_config": json.dumps(fake_make_request_view.get_js_context()),
++        "request_form": None,
++        "user_form": None,
++        "request_config": json.dumps({}),
+     }
+ 
+     return render(request, "froide_food/index.html", context)
+@@ -80,15 +82,16 @@ def make_request(request):
+     if place is None:
+         return redirect("food-index")
+ 
+-    return get_redirect(
+-        request,
+-        default="food-index",
+-        params={
+-            "query": place["name"],
+-            "latlng": "{},{}".format(place["lat"], place["lng"]),
+-            "ident": ident,
+-        },
+-    )
++    return "test"
++    # return get_redirect(
++    #     request,
++    #     default="food-index",
++    #     params={
++    #         "query": place["name"],
++    #         "latlng": "{},{}".format(place["lat"], place["lng"]),
++    #         "ident": ident,
++    #     },
++    # )
+ 
+ 
+ def old_make_request(request, place, ident):
+@@ -108,15 +111,16 @@ def old_make_request(request, place, ident):
+             stopper = True
+ 
+     if stopper or request.GET.get("stopper") is not None:
+-        return get_redirect(
+-            request,
+-            default="food-index",
+-            params={
+-                "query": place["name"],
+-                "latlng": "{},{}".format(place["lat"], place["lng"]),
+-                "ident": ident,
+-            },
+-        )
++        return "test"
++        # return get_redirect(
++        #     request,
++        #     default="food-index",
++        #     params={
++        #         "query": place["name"],
++        #         "latlng": "{},{}".format(place["lat"], place["lng"]),
++        #         "ident": ident,
++        #     },
++        # )
+ 
+     return redirect(url)
+ 
+@@ -143,7 +147,7 @@ def osm_help(request):
+                 venue.save()
+             except VenueRequest.DoesNotExist:
+                 pass
+-        if is_ajax(request):
++        if True: #is_ajax(request):
+             return JsonResponse({})
+         return redirect("food-osm_help")
+ 
+@@ -341,11 +345,11 @@ def stats(request):
+ 
+ def show_reports(request):
+     if not request.user.is_authenticated:
+-        return render_403(request)
++        return "error" # render_403(request)
+     if not request.user.has_perm("froide_food.add_foodsafetyreport"):
+-        return render_403(request)
++        return "error" # render_403(request)
+ 
+-    if is_ajax(request):
++    if True: #is_ajax(request):
+         if request.method == "GET":
+             vri = VenueRequestItem.objects.filter(
+                 Q(foirequest__resolution="successful")
diff --git a/pkgs/by-name/fr/froide-food/froide_avoid_loading_account_module.patch b/pkgs/by-name/fr/froide-food/froide_avoid_loading_account_module.patch
new file mode 100644
index 000000000000..cf3835ca9a6f
--- /dev/null
+++ b/pkgs/by-name/fr/froide-food/froide_avoid_loading_account_module.patch
@@ -0,0 +1,18 @@
+diff --git a/froide/helper/templatetags/permission_helper.py b/froide/helper/templatetags/permission_helper.py
+index c9d692e2..5bddaa21 100644
+--- a/froide/helper/templatetags/permission_helper.py
++++ b/froide/helper/templatetags/permission_helper.py
+@@ -1,7 +1,5 @@
+ from django import template
+ 
+-from ..auth import can_moderate_object
+-
+ register = template.Library()
+ 
+ 
+@@ -12,4 +10,4 @@ def has_perm(user, perm):
+ 
+ @register.filter
+ def can_moderate(obj, request):
+-    return can_moderate_object(obj, request)
++    return False
diff --git a/pkgs/by-name/fr/froide-food/load_extra_settings.patch b/pkgs/by-name/fr/froide-food/load_extra_settings.patch
new file mode 100644
index 000000000000..5f1defcdcd1a
--- /dev/null
+++ b/pkgs/by-name/fr/froide-food/load_extra_settings.patch
@@ -0,0 +1,15 @@
+diff --git a/project/settings.py b/project/settings.py
+index dd282ac..64ff265 100644
+--- a/project/settings.py
++++ b/project/settings.py
+@@ -202,3 +202,10 @@ CMS_CONFIRM_VERSION4 = True
+ 
+ GOVPLAN_NAME = "GovPlan"
+ GOVPLAN_ENABLE_FOIREQUEST = False
++
++EXTRA_SETTINGS_PATH = os.path.join(PROJECT_DIR, 'extra_settings.py')
++
++if os.path.exists(EXTRA_SETTINGS_PATH):
++    with open(EXTRA_SETTINGS_PATH) as f:
++        code = compile(f.read(), EXTRA_SETTINGS_PATH, 'exec')
++        exec(code)
diff --git a/pkgs/by-name/fr/froide-food/package.nix b/pkgs/by-name/fr/froide-food/package.nix
index e8b73edf7403..03d877414e76 100644
--- a/pkgs/by-name/fr/froide-food/package.nix
+++ b/pkgs/by-name/fr/froide-food/package.nix
@@ -9,33 +9,46 @@
   froide-govplan,
   gettext,
   gdal,
+  fetchPnpmDeps,
+  pnpm_10,
 }:
 let
-  python = python3Packages.python.override {
-    packageOverrides = self: super: {
-      django = super.django_5.override { withGdal = true; };
-      django_fix = self.django;
-    };
-  };
+  inherit (froide) python;
+  # python = python3Packages.python.override {
+  #   packageOverrides = self: super: {
+  #     django = super.django_5.override { withGdal = true; };
+  #     django_fix = self.django;
+  #   };
+  # };
 in
-python.pkgs.buildPythonApplication rec {
+python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "froide-food";
-  version = "0-unstable-2025-09-18";
+  version = "0-unstable-2026-02-02";
   pyproject = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "okfde";
     repo = "froide-food";
     # No tagged release yet
-    rev = "a70bfc44e56e5d2338dc4ba3111ed376152d550b";
-    hash = "sha256-yzlT0iEcmUMQwlNj/MyW/GavLupGEMk2e0JrUV/z9g0=";
+    rev = "29b2817b7545a4d06110d40cfd3ab16f3383f58e";
+    hash = "sha256-EgucdiMh0i9dIpQ+mq+3aCkOIGNgzLmkJnS2a3mp2Yc=";
   };
 
   patches = [
     ./add_manage_py.patch
-    #./add_settings_py.patch
+    ./add_settings_py.patch
   ];
 
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-5AxyrK91Dm58b/32KJmVysno4WizXBG71IluwS5JT2Q=";
+  };
+
   build-system = [ python.pkgs.setuptools ];
 
   nativeBuildInputs = [
@@ -47,12 +60,30 @@ python.pkgs.buildPythonApplication rec {
 
   dependencies = with python.pkgs; [
     django-amenities
-    django_fix
+    # django_fix
     geopy
-    psycopg2
     python-dateutil
 
     requests
+
+    celery
+    django-configurations
+    dj-database-url
+    psycopg
+
+    # Patch froide to avoid loading account module
+    (toPythonModule (
+      froide.overridePythonAttrs (prev: {
+        patches = prev.patches ++ [ ./froide_avoid_loading_account_module.patch ];
+        doCheck = false;
+      })
+    ))
+
+    django-filingcabinet
+    django-cms
+    djangocms-alias
+    django-sekizai
+    django-cors-headers
   ];
 
   #env.DJANGO_SETTINGS_MODULE = "froide_food.settings";
@@ -67,7 +98,7 @@ python.pkgs.buildPythonApplication rec {
     cp manage.py $out/${python.sitePackages}/froide_food/
     cp -r frontend $out/${python.sitePackages}/froide_food/
     makeWrapper $out/${python.sitePackages}/froide_food/manage.py $out/bin/froide-food \
-      --prefix PYTHONPATH : ${passthru.pythonPath}:$out/${python.sitePackages}
+      --prefix PYTHONPATH : ${finalAttrs.passthru.pythonPath}:$out/${python.sitePackages}
   '';
 
   passthru = {
@@ -75,7 +106,7 @@ python.pkgs.buildPythonApplication rec {
       inherit (nixosTests) froide-food;
     };
     inherit python;
-    pythonPath = "${python.pkgs.makePythonPath dependencies}";
+    pythonPath = "${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}";
   };
 
   meta = {
@@ -86,4 +117,4 @@ python.pkgs.buildPythonApplication rec {
     mainProgram = "froide-food";
   };
 
-}
+})
