From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.apify-fingerprint-datapoints: init at 0.1.0
Date: Mon, 13 Oct 2025 03:34:34 +0000
Message-ID: <451541.patch.11c028b22d05@nixpkgs.nixlore.dev>
In-Reply-To: <451541@nixpkgs.nixlore.dev>
References: <451541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451541/commits/11c028b22d0556186432535e5449fd09669cda11
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are new dependencies required for the `crawlee` library.

This is the first in a series of PRs to add `crawlee` and its ecosystem.

Builds successfully on x86_64-linux.
---
 .../apify-fingerprint-datapoints/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix

diff --git a/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
new file mode 100644
index 000000000000..745d4f3128e4
--- /dev/null
+++ b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
@@ -0,0 +1,44 @@
+# pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
+
+{
+  lib,
+  buildPythonPackage,
+  # fetchPypi,
+  hatchling,
+  setuptools,
+  fetchurl,
+}:
+
+buildPythonPackage {
+  pname = "apify-fingerprint-datapoints";
+  version = "0.1.0";
+  format = "pyproject";
+
+  # src = fetchPypi {
+  #   inherit pname version;
+  #   hash = "sha256-sF7N7RiSli4yGWzH0cS66GRtNS3k/te8u8OOnGvNQTY=";
+  # };
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/63/7d/355f0d8ac50d03e0877a071deacecb3297d59a52fd2ecf1fab6c9d9474e9/apify_fingerprint_datapoints-0.1.0.tar.gz";
+    hash = "sha256-sF7N7RiSli4yGWzH0cS66GRtNS3k/te8u8OOnGvNQTY=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    setuptools
+  ];
+
+  # It's good practice to run tests if they are available and work offline.
+  # Since you set doCheck = false, we'll keep it that way for now.
+  doCheck = false;
+
+  pythonImportsCheck = [ "apify_fingerprint_datapoints" ];
+
+  meta = with lib; {
+    description = "Fingerprint datapoints files collected by Apify and originally stored at https://github.com/apify/fingerprint-suite. This package contains datafiles and helper functions for getting the path to the datafiles.";
+    homepage = "https://docs.apify.com/academy/anti-scraping/techniques/fingerprinting";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de7b3d5070c4..475289b651b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -779,6 +779,10 @@ self: super: with self; {
 
   apeye-core = callPackage ../development/python-modules/apeye-core { };
 
+  apify-fingerprint-datapoints =
+    callPackage ../development/python-modules/apify-fingerprint-datapoints
+      { };
+
   apipkg = callPackage ../development/python-modules/apipkg { };
 
   apischema = callPackage ../development/python-modules/apischema { };
