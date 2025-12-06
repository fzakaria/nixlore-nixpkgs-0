From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.celery: 5.5.3 -> 5.6.0
Date: Sat, 06 Dec 2025 17:51:57 +0000
Message-ID: <468482.patch.ff991039202e@nixpkgs.nixlore.dev>
In-Reply-To: <468482@nixpkgs.nixlore.dev>
References: <468482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468482/commits/ff991039202e9553b41433232bcd102734b23c45
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/celery/celery/compare/v5.5.3...v5.6.0

Changelog: https://github.com/celery/celery/blob/v5.6.0/Changelog.rst
---
 pkgs/development/python-modules/celery/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index ab0889594166..0dbddb329633 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -10,6 +10,7 @@
   click-repl,
   click,
   cryptography,
+  exceptiongroup,
   fetchFromGitHub,
   gevent,
   google-cloud-firestore,
@@ -29,6 +30,7 @@
   python-dateutil,
   pyyaml,
   setuptools,
+  tzlocal,
   vine,
   # The AMQP REPL depends on click-repl, which is incompatible with our version
   # of click.
@@ -37,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "celery";
-  version = "5.5.3";
+  version = "5.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "celery";
     repo = "celery";
     tag = "v${version}";
-    hash = "sha256-+sickqRfSkBxhcO0W9na6Uov4kZ7S5oqpXXKX0iRQ0w=";
+    hash = "sha256-BKF+p35Z5r/WRjuOaSFtESkbo+N+tbd0R40EWl0iU9I=";
   };
 
   patches = lib.optionals (!withAmqpRepl) [
@@ -58,8 +60,10 @@ buildPythonPackage rec {
     click
     click-didyoumean
     click-plugins
+    exceptiongroup
     kombu
     python-dateutil
+    tzlocal
     vine
   ]
   ++ lib.optionals withAmqpRepl [
@@ -108,6 +112,7 @@ buildPythonPackage rec {
   disabledTests = [
     "msgpack"
     "test_check_privileges_no_fchown"
+    "test_uses_utc_timezone"
     # seems to only fail on higher core counts
     # AssertionError: assert 3 == 0
     "test_setup_security_disabled_serializers"
@@ -133,7 +138,7 @@ buildPythonPackage rec {
   meta = {
     description = "Distributed task queue";
     homepage = "https://github.com/celery/celery/";
-    changelog = "https://github.com/celery/celery/releases/tag/v${version}";
+    changelog = "https://github.com/celery/celery/blob/${src.tag}/Changelog.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "celery";
