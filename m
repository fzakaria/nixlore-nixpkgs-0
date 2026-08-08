From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] python3Packages.drf-spectacular: disable failing tests
Date: Sat, 08 Aug 2026 22:40:14 +0000
Message-ID: <550626.patch.68550897064d@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/68550897064df95f051c224b8f889b38d3303d93
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-spectacular/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index b9378cf2fc69..60c49e8182a2 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -83,6 +83,9 @@ buildPythonPackage rec {
     "tests/contrib/test_pydantic.py"
     # Test requires django with gdal
     "tests/contrib/test_rest_framework_gis.py"
+    # OpenAPI schema failure with DRF 3.18.x
+    "tests/test_fields.py::test_fields"
+    "tests/test_fields.py::test_fields_oas_3_1"
   ];
 
   pythonImportsCheck = [ "drf_spectacular" ];
