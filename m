From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.django-scheduler: 0.10.1 -> 0.11.0
Date: Fri, 24 Jul 2026 04:51:37 +0000
Message-ID: <545121.patch.b12f1df1146a@nixpkgs.nixlore.dev>
In-Reply-To: <545121@nixpkgs.nixlore.dev>
References: <545121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545121/commits/b12f1df1146afdfdb6f86688c07231f025d51053
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/llazzaro/django-scheduler/releases/tag/v0.11.0
---
 .../django-scheduler/default.nix              | 33 +++-------
 .../django-scheduler/index_together.patch     | 65 -------------------
 2 files changed, 9 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-scheduler/index_together.patch

diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
index b6808dfb43f8..1609c6b62a76 100644
--- a/pkgs/development/python-modules/django-scheduler/default.nix
+++ b/pkgs/development/python-modules/django-scheduler/default.nix
@@ -9,20 +9,23 @@
   python-dateutil,
   pytz,
   setuptools,
+  pyprojectVersionPatchHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-scheduler";
-  version = "0.10.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "llazzaro";
     repo = "django-scheduler";
-    tag = version;
-    hash = "sha256-dY2TPo15RRWrv7LheUNJSQl4d/HeptSMM/wQirRSI5w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VdnKXyXGNPlOH50s8vPmF1A6BinntC1i+8v5gup7mts=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -41,31 +44,13 @@ buildPythonPackage rec {
     export DJANGO_SETTINGS_MODULE=tests.settings
   '';
 
-  patches = [
-    # Remove in Django 5.1
-    # https://github.com/llazzaro/django-scheduler/pull/567
-    ./index_together.patch
-  ];
-
-  postPatch = ''
-    # Remove in Django 5.1
-    substituteInPlace tests/settings.py \
-      --replace-fail "SHA1PasswordHasher" "PBKDF2PasswordHasher"
-  '';
-
-  disabledTests = lib.optionals (lib.versionAtLeast django.version "5.1") [
-    # test_delete_event_authenticated_user - AssertionError: 302 != 200
-    "test_delete_event_authenticated_user"
-    "test_event_creation_authenticated_user"
-  ];
-
   pythonImportsCheck = [ "schedule" ];
 
   meta = {
     description = "Calendar app for Django";
     homepage = "https://github.com/llazzaro/django-scheduler";
-    changelog = "https://github.com/llazzaro/django-scheduler/releases/tag/${version}";
+    changelog = "https://github.com/llazzaro/django-scheduler/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/django-scheduler/index_together.patch b/pkgs/development/python-modules/django-scheduler/index_together.patch
deleted file mode 100644
index 5777410eca67..000000000000
--- a/pkgs/development/python-modules/django-scheduler/index_together.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-From d691550163941db6dbcec2f347fee4d3941615a0 Mon Sep 17 00:00:00 2001
-From: Robin <robin@whoisearth.com>
-Date: Wed, 1 Jan 2025 10:31:44 -0500
-Subject: [PATCH 1/2] Update calendars.py
-
-Django 5.1 ... index_together deprecated.
----
- schedule/models/calendars.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/schedule/models/calendars.py b/schedule/models/calendars.py
-index 81f8a7de..d37097a7 100644
---- a/schedule/models/calendars.py
-+++ b/schedule/models/calendars.py
-@@ -231,7 +231,7 @@ class CalendarRelation(models.Model):
-     class Meta:
-         verbose_name = _("calendar relation")
-         verbose_name_plural = _("calendar relations")
--        index_together = [("content_type", "object_id")]
-+        indexes = [models.Index(fields=["content_type", "object_id"])]
- 
-     def __str__(self):
-         return "{} - {}".format(self.calendar, self.content_object)
-
-From 768d2d3842ce6af8115741ef5758a72ab4659491 Mon Sep 17 00:00:00 2001
-From: Robin <robin@whoisearth.com>
-Date: Wed, 1 Jan 2025 10:32:56 -0500
-Subject: [PATCH 2/2] Update events.py
-
-Django 5.1 .... index_together deprecated
----
- schedule/models/events.py | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/schedule/models/events.py b/schedule/models/events.py
-index bf6fa5f1..bc9671c5 100644
---- a/schedule/models/events.py
-+++ b/schedule/models/events.py
-@@ -92,7 +92,7 @@ class Event(models.Model):
-     class Meta:
-         verbose_name = _("event")
-         verbose_name_plural = _("events")
--        index_together = (("start", "end"),)
-+        indexes = [models.Index(fields=["start", "end"])]
- 
-     def __str__(self):
-         return gettext("%(title)s: %(start)s - %(end)s") % {
-@@ -571,7 +571,7 @@ class EventRelation(models.Model):
-     class Meta:
-         verbose_name = _("event relation")
-         verbose_name_plural = _("event relations")
--        index_together = [("content_type", "object_id")]
-+        indexes = [models.Index(fields=["content_type", "object_id"])]
- 
-     def __str__(self):
-         return "{}({})-{}".format(
-@@ -594,7 +594,7 @@ class Occurrence(models.Model):
-     class Meta:
-         verbose_name = _("occurrence")
-         verbose_name_plural = _("occurrences")
--        index_together = (("start", "end"),)
-+        indexes = [models.Index(fields=["start", "end"])]
- 
-     def __init__(self, *args, **kwargs):
-         super().__init__(*args, **kwargs)
