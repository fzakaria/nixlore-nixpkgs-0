From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.swh-scheduler: 3.3.2 -> 3.6.0
Date: Mon, 09 Nov 2026 21:27:17 +0000
Message-ID: <585705.patch.c1b9736bf957@nixpkgs.nixlore.dev>
In-Reply-To: <585705@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705/commits/c1b9736bf95735a070db174258ee5b38c86b07e4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-scheduler/default.nix  | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scheduler/default.nix b/pkgs/development/python-modules/swh-scheduler/default.nix
index b5fc3475dfae..be420793196f 100644
--- a/pkgs/development/python-modules/swh-scheduler/default.nix
+++ b/pkgs/development/python-modules/swh-scheduler/default.nix
@@ -3,9 +3,15 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitLab,
-  setuptools,
-  setuptools-scm,
+
+  # Build system
+  hatchling,
+  hatch-requirements-txt,
+  hatch-vcs,
+
+  # Dependencies
   celery,
+  dateparser,
   flask,
   humanize,
   importlib-metadata,
@@ -13,6 +19,8 @@
   psycopg,
   tabulate,
   swh-storage,
+
+  # Tests
   plotille,
   postgresql,
   postgresqlTestHook,
@@ -31,7 +39,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-scheduler";
-  version = "3.3.2";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -40,16 +48,18 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-scheduler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ELjxZKWCsAQte+KtSdwseMGnMdw65H9PrjuJP0PHtIM=";
+    hash = "sha256-QcVC/H0La6BMR72GdJg0kDznTbPZChmTlrzqCQwKdDs=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatchling
+    hatch-requirements-txt
+    hatch-vcs
   ];
 
   dependencies = [
     celery
+    dateparser
     flask
     humanize
     importlib-metadata
