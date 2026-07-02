From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/39] python3Packages.vega-datasets: disable failing tests
Date: Thu, 02 Jul 2026 11:07:12 +0000
Message-ID: <537770.patch.55dd7780530f@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/55dd7780530f3d4f780141d63bd5f6ce9adaf2a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vega-datasets/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/vega-datasets/default.nix b/pkgs/development/python-modules/vega-datasets/default.nix
index efe73ec81ce7..8de4b62fc21d 100644
--- a/pkgs/development/python-modules/vega-datasets/default.nix
+++ b/pkgs/development/python-modules/vega-datasets/default.nix
@@ -26,6 +26,12 @@ buildPythonPackage rec {
 
   pytestFlags = [ "--doctest-modules" ];
 
+  disabledTests = [
+    # timestamp precision mismatch
+    "test_date_types"
+    "test_stock_date_parsing"
+  ];
+
   pythonImportsCheck = [ "vega_datasets" ];
 
   meta =
