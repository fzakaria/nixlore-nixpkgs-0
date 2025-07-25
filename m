From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pystac-client:_0.8.6_=E2=86=92_0.9.?= =?utf-8?q?0?=
Date: Fri, 25 Jul 2025 20:19:36 +0000
Message-ID: <428441.patch.5c69af230ba1@nixpkgs.nixlore.dev>
In-Reply-To: <428441@nixpkgs.nixlore.dev>
References: <428441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428441/commits/5c69af230ba1184c880a53c772167e5c1d0542d0
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystac-client/default.nix           | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
index fe8cfca42d5e..661e8969bf3e 100644
--- a/pkgs/development/python-modules/pystac-client/default.nix
+++ b/pkgs/development/python-modules/pystac-client/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pystac-client";
-  version = "0.8.6";
+  version = "0.9.0";
   pyproject = true;
   disabled = pythonOlder "3.9";
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "stac-utils";
     repo = "pystac-client";
     tag = "v${version}";
-    hash = "sha256-rbRxqR6hZy284JfQu5+dukFTBHllqzjo0k9aWhrkRAU=";
+    hash = "sha256-+DOWf1ZAwylicdSuOBNivi0Z7DxaymZF756X7fogAjc=";
   };
 
   build-system = [ setuptools ];
@@ -52,6 +52,12 @@ buildPythonPackage rec {
     "-m 'not vcr'"
   ];
 
+  # requires cql2
+  disabledTests = [
+    "test_filter_conversion_to_cql2_json"
+    "test_filter_conversion_to_cql2_text"
+  ];
+
   pythonImportsCheck = [ "pystac_client" ];
 
   meta = {
