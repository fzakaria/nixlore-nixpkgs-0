From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.geohash: init at 1.0
Date: Sun, 21 Jul 2024 04:47:09 +0000
Message-ID: <328819.patch.fa1d071fac8c@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/fa1d071fac8c42592723c293d90d330da0cc424d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

top level geohash
---
 .../python-modules/geohash/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/geohash/default.nix

diff --git a/pkgs/development/python-modules/geohash/default.nix b/pkgs/development/python-modules/geohash/default.nix
new file mode 100644
index 000000000000..904d483df054
--- /dev/null
+++ b/pkgs/development/python-modules/geohash/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "geohash";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vinsci";
+    repo = "geohash";
+    rev = "f31e613e1d2cf97c5e99e78dc2a88383c919b2f0";
+    hash = "sha256-xFzFze/NwhLtfTJ1bIjRzNM3mbgTQ/a0suiqTymlKsE=";
+  };
+
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'docutils>=0.3'" "" # fake dep (testing)
+  '';
+
+  doCheck = false; # test is written in python2
+  pythonImportCheck = [ "geohash" ];
+
+  meta = {
+    description = "Python module to decode/encode Geohashes to/from latitude and longitude";
+    homepage = "https://github.com/darcy-r/geoparquet-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8920d4bdcdf2..37bd56acb803 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5281,6 +5281,8 @@ self: super: with self; {
 
   geographiclib = callPackage ../development/python-modules/geographiclib { };
 
+  geohash = callPackage ../development/python-modules/geohash { };
+
   geoip2 = callPackage ../development/python-modules/geoip2 { };
 
   geoip = callPackage ../development/python-modules/geoip {
