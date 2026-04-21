From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:11 +0000
Message-ID: <512046.patch.6496621c736d@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/6496621c736d2802e3bfe9bdbd26e25964cc7ba4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../funkwhale/replace-unicode-slugify.patch   | 53 +++++++++++++------
 1 file changed, 37 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch b/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch
index 9e4366243ebd..763e9c3ca7fe 100644
--- a/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch
+++ b/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch
@@ -1,45 +1,66 @@
 diff --git a/funkwhale_api/common/storage.py b/funkwhale_api/common/storage.py
-index ebf70a367..b9bbe72d5 100644
+index 97ef6cfd4..1e396400f 100644
 --- a/funkwhale_api/common/storage.py
 +++ b/funkwhale_api/common/storage.py
-@@ -1,4 +1,5 @@
+@@ -1,5 +1,6 @@
+ import functools
  import os
 +import re
  import shutil
  
  import slugify
-@@ -10,7 +11,7 @@ def asciionly(name):
+@@ -9,8 +10,18 @@ from django.core.files.storage import FileSystemStorage
+ def asciionly(name):
      """
      Convert unicode characters in name to ASCII characters.
++    Using separator="" drops non-whitelisted characters without turning them into
++    hyphens, while re.sub converts whitespace to hyphens.
      """
 -    return slugify.slugify(name, ok=slugify.SLUG_OK + ".", only_ascii=True)
-+    return re.sub(r"[\s]+", "-", slugify.slugify(name, regex_pattern=r"[^\s\-_~\.a-zA-Z0-9]+", separator=""))
++    return re.sub(
++        r"[\s]+",
++        "-",
++        slugify.slugify(
++            name,
++            regex_pattern=r"[^\s\-_~\.a-zA-Z0-9]+",
++            separator="",
++        ),
++    )
  
  
  class ASCIIFileSystemStorage(FileSystemStorage):
 diff --git a/funkwhale_api/music/models.py b/funkwhale_api/music/models.py
-index b87db2145..3e7251e36 100644
+index 5ad283f3a..7ad35a2fb 100644
 --- a/funkwhale_api/music/models.py
 +++ b/funkwhale_api/music/models.py
-@@ -3,6 +3,7 @@ import itertools
- import logging
- import os
- import random
-+import re
- import shutil
- import tempfile
- import urllib.parse
-@@ -791,7 +792,7 @@ TRACK_FILE_IMPORT_STATUS_CHOICES = (
+@@ -10,7 +10,6 @@ import uuid
+ 
+ import arrow
+ import ffmpeg
+-import slugify
+ from django.conf import settings
+ from django.contrib.contenttypes.fields import GenericForeignKey, GenericRelation
+ from django.contrib.contenttypes.models import ContentType
+@@ -32,7 +31,7 @@ from django.utils import timezone
+ from funkwhale_api import musicbrainz
+ from funkwhale_api.common import fields
+ from funkwhale_api.common import models as common_models
+-from funkwhale_api.common import preferences, session
++from funkwhale_api.common import preferences, session, storage
+ from funkwhale_api.common import utils as common_utils
+ from funkwhale_api.common.validators import hex_color_validator
+ from funkwhale_api.federation import models as federation_models
+@@ -877,7 +876,7 @@ TRACK_FILE_IMPORT_STATUS_CHOICES = (
  
  def get_file_path(instance, filename):
      # Convert unicode characters in name to ASCII characters.
 -    filename = slugify.slugify(filename, ok=slugify.SLUG_OK + ".", only_ascii=True)
-+    filename = re.sub(r"[\s]+", "-", slugify.slugify(filename, regex_pattern=r"[^\s\-_~\.a-zA-Z0-9]+", separator=""))
++    filename = storage.asciionly(filename)
  
      if isinstance(instance, UploadVersion):
          return common_utils.ChunkedPath("transcoded")(instance, filename)
 diff --git a/pyproject.toml b/pyproject.toml
-index b5aad994e..b68e92fd2 100644
+index a7754034e..ec4c44fb0 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
 @@ -99,7 +99,7 @@ typesense = { version = "==2.0.0", optional = true }
