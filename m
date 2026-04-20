From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django-health-check: add optional-dependencies
Date: Mon, 20 Apr 2026 22:52:55 +0000
Message-ID: <511899.patch.ae479bdbb797@nixpkgs.nixlore.dev>
In-Reply-To: <511899@nixpkgs.nixlore.dev>
References: <511899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511899/commits/ae479bdbb797ae33e9320753b91584dbf99ac7a0
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-health-check/default.nix           | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 267c8a1a3b7d..655e2724a67b 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -2,16 +2,22 @@
   lib,
   stdenv,
   buildPythonPackage,
+  celery,
   fetchFromGitHub,
   flit-core,
   flit-scm,
   pytest-cov-stub,
   pytest-django,
   pytestCheckHook,
+  redis,
   psutil,
   dnspython,
   pytest-asyncio,
   libredirect,
+  confluent-kafka,
+  aio-pika,
+  httpx,
+  feedparser,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +41,19 @@ buildPythonPackage rec {
     dnspython
   ];
 
+  optional-dependencies = {
+    psutil = [ psutil ];
+    celery = [ celery ];
+    kafka = [ confluent-kafka ];
+    rabbitmq = [ aio-pika ];
+    redis = [ redis ];
+    rss = [
+      httpx
+      feedparser
+    ];
+    atlassian = [ httpx ];
+  };
+
   nativeCheckInputs = [
     pytest-cov-stub
     pytest-django
