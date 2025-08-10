From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] paperless-ngx: fix build with latest concurrent-log-handler
Date: Sun, 10 Aug 2025 10:36:15 +0000
Message-ID: <432489.patch.b0cab1384f9c@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/b0cab1384f9c2bbdc3d0c7cbc08eca2fad9f8d48
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concurrent-log-handler.patch              | 21 +++++++++++++++++++
 pkgs/by-name/pa/paperless-ngx/package.nix     |  8 +++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pa/paperless-ngx/concurrent-log-handler.patch

diff --git a/pkgs/by-name/pa/paperless-ngx/concurrent-log-handler.patch b/pkgs/by-name/pa/paperless-ngx/concurrent-log-handler.patch
new file mode 100644
index 000000000000..53c7d86b533e
--- /dev/null
+++ b/pkgs/by-name/pa/paperless-ngx/concurrent-log-handler.patch
@@ -0,0 +1,21 @@
+diff --git a/src/paperless/settings.py b/src/paperless/settings.py
+index 3b69b2fc2..8549b9396 100644
+--- a/src/paperless/settings.py
++++ b/src/paperless/settings.py
+@@ -11,7 +11,6 @@ from typing import Final
+ from urllib.parse import urlparse
+ 
+ from celery.schedules import crontab
+-from concurrent_log_handler.queue import setup_logging_queues
+ from django.utils.translation import gettext_lazy as _
+ from dotenv import load_dotenv
+ 
+@@ -803,8 +802,6 @@ USE_TZ = True
+ # Logging                                                                     #
+ ###############################################################################
+ 
+-setup_logging_queues()
+-
+ LOGGING_DIR.mkdir(parents=True, exist_ok=True)
+ 
+ LOGROTATE_MAX_SIZE = os.getenv("PAPERLESS_LOGROTATE_MAX_SIZE", 1024 * 1024)
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 12edfd5b1e7e..5bb684d837a2 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPypi,
+  fetchpatch,
   node-gyp,
   nodejs_20,
   nixosTests,
@@ -144,6 +145,13 @@ python.pkgs.buildPythonApplication rec {
 
   inherit version src;
 
+  # Manual partial backport of https://github.com/paperless-ngx/paperless-ngx/commit/9889c59d3daa8f4ac8ec2400c00ddc36a7ca63c9
+  # Fixes build with latest concurrent-log-handler.
+  # FIXME: remove in next update
+  patches = [
+    ./concurrent-log-handler.patch
+  ];
+
   postPatch = ''
     # pytest-xdist with to many threads makes the tests flaky
     if (( $NIX_BUILD_CORES > 3)); then
