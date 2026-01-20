From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geoip2: run all tests
Date: Tue, 20 Jan 2026 05:14:14 +0000
Message-ID: <481851.patch.149e5d9ad134@nixpkgs.nixlore.dev>
In-Reply-To: <481851@nixpkgs.nixlore.dev>
References: <481851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481851/commits/149e5d9ad134f131ebbb75ba6d13f5ecb32efac9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoip2/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
index 828db106a9a5..461fac33435c 100644
--- a/pkgs/development/python-modules/geoip2/default.nix
+++ b/pkgs/development/python-modules/geoip2/default.nix
@@ -6,7 +6,6 @@
   h11,
   maxminddb,
   pytestCheckHook,
-  pythonAtLeast,
   requests-mock,
   pytest-httpserver,
   requests,
@@ -46,13 +45,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "geoip2" ];
 
-  disabledTests =
-    lib.optionals (pythonAtLeast "3.10") [
-      # https://github.com/maxmind/GeoIP2-python/pull/136
-      "TestAsyncClient"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.10") [ "test_request" ];
-
   meta = {
     description = "GeoIP2 webservice client and database reader";
     homepage = "https://github.com/maxmind/GeoIP2-python";
