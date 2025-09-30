From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.redis-om: fix pythonImportsCheck
Date: Tue, 30 Sep 2025 16:11:04 +0000
Message-ID: <447515.patch.fab6bb5d81b8@nixpkgs.nixlore.dev>
In-Reply-To: <447515@nixpkgs.nixlore.dev>
References: <447515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447515/commits/fab6bb5d81b82b09f86739f48f7e51ab3c56462f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/redis-om/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index 5800bcb20004..336491a51b04 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  fetchpatch,
   unasync,
   poetry-core,
   python,
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "0.3.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-om-python";
@@ -33,6 +31,15 @@ buildPythonPackage rec {
     hash = "sha256-TfwMYDZYDKCdI5i8izBVZaXN5GC/Skhkl905c/DHuXY=";
   };
 
+  patches = [
+    # Include redis_om package, https://github.com/redis/redis-om-python/pull/718
+    (fetchpatch {
+      name = "include-redis_om.patch";
+      url = "https://github.com/redis/redis-om-python/commit/cc03485f148dcc2f455dd8cafd3b116758504c50.patch";
+      hash = "sha256-UzQfRbLCTnKW5jxQhldI9KCuN//bx3/PvNnfd872D+o=";
+    })
+  ];
+
   build-system = [
     unasync
     poetry-core
