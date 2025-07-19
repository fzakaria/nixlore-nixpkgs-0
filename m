From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.noaa-coops: init at 0.4.0
Date: Sat, 19 Jul 2025 03:36:59 +0000
Message-ID: <426563.patch.948acc516708@nixpkgs.nixlore.dev>
In-Reply-To: <426563@nixpkgs.nixlore.dev>
References: <426563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426563/commits/948acc5167089236387c020683d75db5dea6a6cc
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/noaa-coops/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/noaa-coops/default.nix

diff --git a/pkgs/development/python-modules/noaa-coops/default.nix b/pkgs/development/python-modules/noaa-coops/default.nix
new file mode 100644
index 000000000000..a601f1373452
--- /dev/null
+++ b/pkgs/development/python-modules/noaa-coops/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+  pandas,
+  poetry-core,
+  pythonOlder,
+  requests,
+  zeep,
+}:
+
+buildPythonPackage rec {
+  pname = "noaa-coops";
+  version = "0.4.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "noaa_coops";
+    inherit version;
+    hash = "sha256-m3hTzUspYTMukwcj3uBbRahTmXbL1aJVD9NXfjwghB8=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pandas
+    requests
+    zeep
+  ];
+
+  # The package does not include tests in the PyPI source distribution
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "noaa_coops"
+    "noaa_coops.station"
+  ];
+
+  meta = {
+    description = "Python wrapper for NOAA CO-OPS Tides & Currents Data and Metadata APIs";
+    homepage = "https://github.com/GClunies/noaa_coops";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..5094fa7143ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10356,6 +10356,8 @@ self: super: with self; {
 
   nnpdf = toPythonModule (pkgs.nnpdf.override { python3 = python; });
 
+  noaa-coops = callPackage ../development/python-modules/noaa-coops { };
+
   nocasedict = callPackage ../development/python-modules/nocasedict { };
 
   nocaselist = callPackage ../development/python-modules/nocaselist { };
