From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] szurubooru: 2.5-unstable-2025-07-19 -> 2.5-unstable-2026-07-25
Date: Fri, 21 Aug 2026 07:03:17 +0000
Message-ID: <554949.patch.55a9ca269cae@nixpkgs.nixlore.dev>
In-Reply-To: <554949@nixpkgs.nixlore.dev>
References: <554949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554949/commits/55a9ca269cae9b16a276cd422cd5f7d13ff43724
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../szurubooru/001-server-pillow-heif.patch   | 66 -------------------
 pkgs/servers/web-apps/szurubooru/default.nix  |  6 +-
 pkgs/servers/web-apps/szurubooru/server.nix   | 38 ++---------
 3 files changed, 8 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/szurubooru/001-server-pillow-heif.patch

diff --git a/pkgs/servers/web-apps/szurubooru/001-server-pillow-heif.patch b/pkgs/servers/web-apps/szurubooru/001-server-pillow-heif.patch
deleted file mode 100644
index d36d558fbf42..000000000000
--- a/pkgs/servers/web-apps/szurubooru/001-server-pillow-heif.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-commit f89ce378d3b405d69635da28dfd57adced23aa17
-Author: kuflierl <41301536+kuflierl@users.noreply.github.com>
-Date:   Mon Sep 15 20:14:08 2025 +0200
-
-    server: replace pillow-avif-plugin, pyheif, heif-image-plugin with pillow-heif
-
-diff --git a/requirements.txt b/requirements.txt
-index ffe18f0c..16a72750 100644
---- a/requirements.txt
-+++ b/requirements.txt
-@@ -1,12 +1,10 @@
- alembic>=0.8.5
- certifi>=2017.11.5
- coloredlogs==5.0
--heif-image-plugin==0.3.2
- numpy>=1.8.2
--pillow-avif-plugin~=1.1.0
--pillow>=4.3.0
-+pillow>=11.2.1
-+pillow-heif>=1.0.0
- psycopg2-binary>=2.6.1
--pyheif==0.6.1
- pynacl>=1.2.1
- pyRFC3339>=1.0
- pytz>=2018.3
-diff --git a/szurubooru/func/image_hash.py b/szurubooru/func/image_hash.py
-index 76d5a846..b89541eb 100644
---- a/szurubooru/func/image_hash.py
-+++ b/szurubooru/func/image_hash.py
-@@ -4,13 +4,13 @@ from datetime import datetime
- from io import BytesIO
- from typing import Any, Callable, List, Optional, Set, Tuple
- 
--import HeifImagePlugin
-+from pillow_heif import register_heif_opener
- import numpy as np
--import pillow_avif
- from PIL import Image
- 
- from szurubooru import config, errors
- 
-+register_heif_opener()
- logger = logging.getLogger(__name__)
- 
- # Math based on paper from H. Chi Wong, Marshall Bern and David Goldberg
-diff --git a/szurubooru/func/images.py b/szurubooru/func/images.py
-index e135d182..f4b5aa5b 100644
---- a/szurubooru/func/images.py
-+++ b/szurubooru/func/images.py
-@@ -7,14 +7,14 @@ import subprocess
- from io import BytesIO
- from typing import List
- 
--import HeifImagePlugin
--import pillow_avif
-+from pillow_heif import register_heif_opener
- from PIL import Image as PILImage
- 
- from szurubooru import errors
- from szurubooru.func import mime, util
- 
- logger = logging.getLogger(__name__)
-+register_heif_opener()
- 
- 
- def convert_heif_to_png(content: bytes) -> bytes:
diff --git a/pkgs/servers/web-apps/szurubooru/default.nix b/pkgs/servers/web-apps/szurubooru/default.nix
index ebafb8a99a33..4202a62dbbd6 100644
--- a/pkgs/servers/web-apps/szurubooru/default.nix
+++ b/pkgs/servers/web-apps/szurubooru/default.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.5-unstable-2025-07-19";
+  version = "2.5-unstable-2026-07-25";
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "szurubooru";
-    rev = "5a0f8867f3af1556d82c1ad7e29977903300c2dd";
-    hash = "sha256-ihocmBS4h23bb4ZRhHEXvnHiNfRMPdUe94B5K9bi2E4=";
+    rev = "10ac8509ff73d539360215f65b95ad704e6a2740";
+    hash = "sha256-7uvhB1kaRUpPr2qWcoVNXtOzK218w8SY3AsCPF0HeF4=";
   };
 in
 
diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index 00f679e5899e..9eee0883c0f9 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -3,48 +3,20 @@
   version,
   lib,
   nixosTests,
-  fetchPypi,
   python3,
   ffmpeg-full,
   szurubooru,
 }:
 
-let
-  overrides = [
-    (self: super: {
-      alembic = super.alembic.overridePythonAttrs (oldAttrs: rec {
-        version = "1.14.1";
-        src = fetchPypi {
-          pname = "alembic";
-          inherit version;
-          sha256 = "sha256-SW6IgkWlOt8UmPyrMXE6Rpxlg2+N524BOZqhw+kN0hM=";
-        };
-        doCheck = false;
-      });
-
-      sqlalchemy = self.sqlalchemy_1_4;
-    })
-  ];
-
-  python = python3.override {
-    self = python;
-    packageOverrides = lib.composeManyExtensions overrides;
-  };
-in
-
-python.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication {
   pname = "szurubooru-server";
   inherit version;
   pyproject = true;
 
   src = "${src}/server";
 
-  patches = [
-    ./001-server-pillow-heif.patch
-  ];
-
-  nativeBuildInputs = with python.pkgs; [ setuptools ];
-  propagatedBuildInputs = with python.pkgs; [
+  nativeBuildInputs = with python3.pkgs; [ setuptools ];
+  propagatedBuildInputs = with python3.pkgs; [
     certifi
     coloredlogs
     legacy-cgi
@@ -73,13 +45,13 @@ python.pkgs.buildPythonApplication {
 
   # Database migration. Needs the szurubooru server in its environment for the
   # migration to complete successfully.
-  passthru.alembic = python.pkgs.alembic.overrideAttrs (old: {
+  passthru.alembic = python3.pkgs.alembic.overrideAttrs (old: {
     propagatedBuildInputs = old.propagatedBuildInputs ++ [
       szurubooru.server
     ];
   });
   # Waitress is used to run the serer.
-  passthru.waitress = python.pkgs.waitress.overrideAttrs (old: {
+  passthru.waitress = python3.pkgs.waitress.overrideAttrs (old: {
     propagatedBuildInputs = old.propagatedBuildInputs ++ [
       szurubooru.server
     ];
