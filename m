From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.django-vpg: 0.4.0 -> 0.6.2
Date: Tue, 10 Nov 2026 02:03:59 +0000
Message-ID: <585863.patch.589b358f61b9@nixpkgs.nixlore.dev>
In-Reply-To: <585863@nixpkgs.nixlore.dev>
References: <585863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585863/commits/589b358f61b9b0262fe3c61c8dcb9676d5cea0e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/django-vpg/-/compare/v0.4.0...v0.6.2

Changelog: https://gitlab.com/glitchtip/django-vpg/-/releases/v0.6.2
---
 .../python-modules/django-vpg/default.nix     | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-vpg/default.nix b/pkgs/development/python-modules/django-vpg/default.nix
index baaa752125c3..6c7faba06953 100644
--- a/pkgs/development/python-modules/django-vpg/default.nix
+++ b/pkgs/development/python-modules/django-vpg/default.nix
@@ -1,9 +1,12 @@
 {
   lib,
   aws-lc,
+  boto3,
   buildPythonPackage,
+  cacert,
   django,
   django-async-backend,
+  fetchpatch,
   fetchFromGitLab,
   pkg-config,
   postgresql,
@@ -17,21 +20,30 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-vpg";
-  version = "0.4.0";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vpg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OTmiTuEITDXvjfwfMsDsFGB+/RitpixPZkaQsgTccw8=";
+    hash = "sha256-rw91j+a7xbcfM/Xk9CR/dFpLJPFlkEFyQfFEpVkTxlI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-OogYNLzPk7Dxkzkevkjsgrl8fRb1TE9wEqhVIRkhknU=";
+    hash = "sha256-18MJRjbK/1R7sHCCbtOO9w2eJ3idfCFJIJvAynQZp6s=";
   };
 
+  patches = [
+    # psycopg 3.3.6 changed interval typmod 0xffff to mean unspecified precision
+    (fetchpatch {
+      url = "https://gitlab.com/glitchtip/django-vpg/-/commit/45878878a722d02af530be90ec054fe1ae99d28f.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-p3n0sIoBHrJxOEw1VgJV3mezQGIe1HwHteLwrZc7W/Y=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.cargoSetupHook
@@ -47,6 +59,7 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     async = [ django-async-backend ];
+    aws = [ boto3 ];
   };
 
   pythonImportsCheck = [ "django_vpg" ];
@@ -62,15 +75,14 @@ buildPythonPackage (finalAttrs: {
   postgresqlEnableTCP = 1;
 
   nativeCheckInputs = [
+    cacert
     postgresql
     postgresqlTestHook
     pytest-asyncio
     pytest-postgresql
     pytestCheckHook
   ]
-  ++ lib.optionals (
-    lib.versions.major django.version == "6"
-  ) finalAttrs.passthru.optional-dependencies.async;
+  ++ finalAttrs.passthru.optional-dependencies.async;
 
   meta = {
     description = "Rust-powered PostgreSQL driver and Django database backend";
@@ -80,5 +92,6 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       felbinger
     ];
+    broken = lib.versionOlder django.version "6.1";
   };
 })
