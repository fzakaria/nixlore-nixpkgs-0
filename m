From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.automate-home: 0.9.1 -> 0.9.1-unstable-2026-11-15
Date: Thu, 26 Nov 2026 01:34:59 +0000
Message-ID: <593384.patch.0d1d7d2da02f@nixpkgs.nixlore.dev>
In-Reply-To: <593384@nixpkgs.nixlore.dev>
References: <593384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593384/commits/0d1d7d2da02f478a5b507792c5903c1d6ca9f9e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/automate-home/default.nix  | 35 +++++++------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/automate-home/default.nix b/pkgs/development/python-modules/automate-home/default.nix
index 5c612efc7144..0db186c9caa3 100644
--- a/pkgs/development/python-modules/automate-home/default.nix
+++ b/pkgs/development/python-modules/automate-home/default.nix
@@ -1,47 +1,38 @@
 {
   lib,
-  aioredis,
   apscheduler,
   buildPythonPackage,
   ephem,
-  fetchPypi,
+  fetchFromGitHub,
   hiredis,
   pytestCheckHook,
-  pythonAtLeast,
   pytz,
   pyyaml,
+  redis,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "automate-home";
-  version = "0.9.1";
+  version = "0.9.1-unstable-2026-11-15";
   pyproject = true;
 
-  # Typing issue
-  disabled = pythonAtLeast "3.12";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-41qd+KPSrOrczkovwXht3irbcYlYehBZ1HZ44yZe4cM=";
+  src = fetchFromGitHub {
+    owner = "majamassarini";
+    repo = "automate-home";
+    rev = "79f5212df30924812c91dc40d709dd60ae6c4467";
+    hash = "sha256-6TsUHTZ2iZEe9ULCRbHjbDQIquPULOCAVZ0t9d8+z9I=";
   };
 
-  postPatch = ''
-    # Rename pyephem, https://github.com/majamassarini/automate-home/pull/3
-    substituteInPlace setup.py \
-      --replace-fail "pyephem" "ephem" \
-      --replace-fail "aioredis==1.3.1" "aioredis"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
     apscheduler
-    hiredis
-    aioredis
     ephem
+    hiredis
     pytz
     pyyaml
+    redis
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -51,8 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module to automate (home) devices";
     homepage = "https://github.com/majamassarini/automate-home";
-    changelog = "https://github.com/majamassarini/automate-home/releases/tag/${version}";
+    changelog = "https://github.com/majamassarini/automate-home/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
