From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redis-om: 0.3.5 -> 1.1.0
Date: Wed, 06 May 2026 15:14:25 +0000
Message-ID: <517341.patch.d22614f0c615@nixpkgs.nixlore.dev>
In-Reply-To: <517341@nixpkgs.nixlore.dev>
References: <517341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517341/commits/d22614f0c6153357122b246e82b023230d6ec0af
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis-om-python/releases/tag/v1.1.0

diff: https://github.com/redis/redis-om-python/compare/v0.3.5...v1.1.0
---
 .../python-modules/redis-om/default.nix       | 39 +++++++++----------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index 5937f8d8faa6..b02d77f80ab9 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -2,16 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+  hatchling,
   unasync,
-  poetry-core,
   python,
   click,
   hiredis,
   more-itertools,
   pydantic,
+  pydantic-extra-types,
   python-ulid,
   redis,
+  redisvl,
   redisTestHook,
   types-redis,
   typing-extensions,
@@ -21,46 +22,44 @@
 
 buildPythonPackage rec {
   pname = "redis-om";
-  version = "0.3.5";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-om-python";
     tag = "v${version}";
-    hash = "sha256-TfwMYDZYDKCdI5i8izBVZaXN5GC/Skhkl905c/DHuXY=";
+    hash = "sha256-qjGrhEINW9p2Rd3O5WI4QKYcj8tn/FI3pjnhI1k3mmc=";
   };
 
-  patches = [
-    # Include redis_om package, https://github.com/redis/redis-om-python/pull/718
-    (fetchpatch {
-      name = "include-redis_om.patch";
-      url = "https://github.com/redis/redis-om-python/commit/cc03485f148dcc2f455dd8cafd3b116758504c50.patch";
-      hash = "sha256-UzQfRbLCTnKW5jxQhldI9KCuN//bx3/PvNnfd872D+o=";
-    })
-  ];
-
   build-system = [
+    hatchling
     unasync
-    poetry-core
   ];
 
-  # it has not been maintained at all for a half year and some dependencies are outdated
-  # https://github.com/redis/redis-om-python/pull/554
-  # https://github.com/redis/redis-om-python/pull/577
-  pythonRelaxDeps = true;
-
   dependencies = [
     click
     hiredis
     more-itertools
     pydantic
+    pydantic-extra-types
     python-ulid
     redis
+    redisvl
     types-redis
     typing-extensions
   ];
 
+  postPatch = ''
+    # We don't want to use a formatter in our build.
+    substituteInPlace make_sync.py \
+      --replace-fail 'ruff' 'true'
+
+    # Fix `click` not finding the correct package to use for the version command.
+    substituteInPlace aredis_om/cli/main.py \
+      --replace-fail '@click.version_option()' '@click.version_option(package_name = "redis_om")'
+  '';
+
   preBuild = ''
     ${python.pythonOnBuildForHost.interpreter} make_sync.py
   '';
@@ -82,7 +81,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Object mapping, and more, for Redis and Python";
-    mainProgram = "migrate";
+    mainProgram = "om";
     homepage = "https://github.com/redis/redis-om-python";
     changelog = "https://github.com/redis/redis-om-python/releases/tag/${src.tag}";
     license = lib.licenses.mit;
