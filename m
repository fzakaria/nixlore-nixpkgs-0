From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.rucio: 37.7.1 -> 38.0.0
Date: Wed, 27 Aug 2025 23:17:19 +0000
Message-ID: <437710.patch.dc473d502039@nixpkgs.nixlore.dev>
In-Reply-To: <437710@nixpkgs.nixlore.dev>
References: <437710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437710/commits/dc473d50203936f0ec0c76d38385b14dd9ca4116
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rucio/rucio/releases/tag/38.0.0
---
 .../python-modules/rucio/default.nix          | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 7e43bc92ac3d..05eaf5eb21b0 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
+  packaging,
   setuptools,
+  wheel,
 
   # dependencies
   alembic,
@@ -25,50 +27,64 @@
   python-magic,
   redis,
   requests,
+  rich,
   sqlalchemy,
   statsd,
   stomp-py,
   tabulate,
+  typing-extensions,
   urllib3,
 
   # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
-  pname = "rucio";
-  version = "37.7.1";
-  pyproject = true;
+let
+  version = "38.0.0";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-PZ6g/ILs1ed+lxcH2GyV1YJyJqLgYb5/xQ31OXiXnBU=";
+    hash = "sha256-/uA1PfP5K/Z22QcqQKez70dQJ4lTOLiQHQwEi1mkLPo=";
   };
+in
+buildPythonPackage {
+  pname = "rucio";
+  inherit version src;
+  pyproject = true;
+
+  # future-1.0.0 not supported for interpreter python3.13
+  disabled = pythonAtLeast "3.13";
 
   pythonRelaxDeps = [
     "alembic"
     "argcomplete"
-    "boto3"
     "dogpile.cache"
     "flask"
     "geoip2"
     "google-auth"
     "jsonschema"
     "oic"
+    "packaging"
     "paramiko"
     "prometheus_client"
     "python-dateutil"
     "redis"
     "requests"
+    "rich"
     "sqlalchemy"
     "stomp.py"
+    "typing_extensions"
     "urllib3"
   ];
 
+  pythonRemoveDeps = [ "boto" ];
+
   build-system = [
+    packaging
     setuptools
+    wheel
   ];
 
   dependencies = [
@@ -82,6 +98,7 @@ buildPythonPackage rec {
     google-auth
     jsonschema
     oic
+    packaging
     paramiko
     prometheus-client
     pymemcache
@@ -89,10 +106,12 @@ buildPythonPackage rec {
     python-magic
     redis
     requests
+    rich
     sqlalchemy
     statsd
     stomp-py
     tabulate
+    typing-extensions
     urllib3
   ];
 
