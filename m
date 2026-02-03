From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.apify-fingerprint-datapoints: init at 0.10.0
Date: Tue, 03 Feb 2026 22:36:43 +0000
Message-ID: <486725.patch.1d15b71a4987@nixpkgs.nixlore.dev>
In-Reply-To: <486725@nixpkgs.nixlore.dev>
References: <486725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486725/commits/1d15b71a49874e37d60d25debd3d9118a3ef71ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Browser fingerprint datapoints collected by Apify

https://pypi.org/project/apify-fingerprint-datapoints/
---
 .../apify-fingerprint-datapoints/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix

diff --git a/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
new file mode 100644
index 000000000000..a711e100a8c0
--- /dev/null
+++ b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "apify-fingerprint-datapoints";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "apify_fingerprint_datapoints";
+    inherit (finalAttrs) version;
+    hash = "sha256-FObB0yFu/t1RtnCYyDuzIzgm4mHu8mC+cATzciGd2VA=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "apify_fingerprint_datapoints" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Browser fingerprint datapoints collected by Apify";
+    homepage = "https://pypi.org/project/apify-fingerprint-datapoints/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2af888ba5d1d..1db64ff209df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -816,6 +816,10 @@ self: super: with self; {
 
   apiflask = callPackage ../development/python-modules/apiflask { };
 
+  apify-fingerprint-datapoints =
+    callPackage ../development/python-modules/apify-fingerprint-datapoints
+      { };
+
   apipkg = callPackage ../development/python-modules/apipkg { };
 
   apischema = callPackage ../development/python-modules/apischema { };
