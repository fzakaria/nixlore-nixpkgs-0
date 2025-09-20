From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.flask-dramatiq: 0.6.0 -> 0.8.0
Date: Sat, 20 Sep 2025 15:37:20 +0000
Message-ID: <444673.patch.e44b628f92c4@nixpkgs.nixlore.dev>
In-Reply-To: <444673@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673/commits/e44b628f92c414d4be04ea1c0d66f807997155f3
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-dramatiq/default.nix | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 3dece04ef7a3..86514a6bad44 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -2,11 +2,13 @@
   lib,
   buildPythonPackage,
   dramatiq,
-  fetchFromGitLab,
+  fetchFromGitHub,
   flask-migrate,
+  flask-sqlalchemy,
   flask,
+  httpx,
   periodiq,
-  poetry-core,
+  hatchling,
   postgresql,
   postgresqlTestHook,
   psycopg2,
@@ -16,35 +18,33 @@
   requests,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "flask-dramatiq";
-  version = "0.6.0";
+  version = "0.8.0";
   pyproject = true;
 
-  src = fetchFromGitLab {
-    owner = "bersace";
+  src = fetchFromGitHub {
+    owner = "pallets-eco";
     repo = "flask-dramatiq";
-    rev = "840209e9bf582b4dda468e8bba515f248f3f8534";
-    hash = "sha256-qjV1zyVzHPXMt+oUeGBdP9XVlbcSz2MF9Zygj543T4w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gt9yynbmFWMISP1U0jRjU6oY3ImrLxYa2D0xf0llCEg=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'poetry>=0.12' 'poetry-core' \
-      --replace 'poetry.masonry.api' 'poetry.core.masonry.api'
-
     patchShebangs --build ./example.py
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [ "dramatiq" ];
 
   dependencies = [ dramatiq ];
 
   nativeCheckInputs = [
+    flask-sqlalchemy
     flask
     flask-migrate
+    httpx
     periodiq
     postgresql
     postgresqlTestHook
@@ -54,7 +54,8 @@ buildPythonPackage {
     pytestCheckHook
     requests
   ]
-  ++ dramatiq.optional-dependencies.rabbitmq;
+  ++ dramatiq.optional-dependencies.rabbitmq
+  ++ dramatiq.optional-dependencies.watch;
 
   postgresqlTestSetupPost = ''
     substituteInPlace config.py \
@@ -72,8 +73,8 @@ buildPythonPackage {
 
   meta = {
     description = "Adds Dramatiq support to your Flask application";
-    homepage = "https://gitlab.com/bersace/flask-dramatiq";
+    homepage = "https://github.com/pallets-eco/flask-dramatiq";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ traxys ];
   };
-}
+})
