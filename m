From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pdstags: init at 2026.1.29
Date: Tue, 10 Mar 2026 01:33:29 +0000
Message-ID: <498415.patch.2d10e963bcd2@nixpkgs.nixlore.dev>
In-Reply-To: <498415@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415/commits/2d10e963bcd2347dbaa1c3d47365f519380abd80
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psdtags/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/psdtags/default.nix

diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
new file mode 100644
index 000000000000..2dd7778bb9cf
--- /dev/null
+++ b/pkgs/development/python-modules/psdtags/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  imagecodecs,
+  matplotlib,
+  tifffile,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "psdtags";
+  version = "2026.1.29";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-IzEX02BICa051sUrGKpL7+/BUkd4F2sWmO8IDD3cKP4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  optional-dependencies = {
+    all = [
+      imagecodecs
+      matplotlib
+      tifffile
+    ];
+  };
+
+  pythonImportsCheck = [
+    "psdtags"
+  ];
+
+  meta = {
+    description = "Read and write layered TIFF ImageSourceData and ImageResources tags";
+    homepage = "https://github.com/cgohlke/psdtags";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ paperdigits ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e033c48f7670..3e97460c0410 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14084,6 +14084,8 @@ self: super: with self; {
 
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
+  psdtags = callPackage ../development/python-modules/psdtags { };
+
   psnawp = callPackage ../development/python-modules/psnawp { };
 
   psrpcore = callPackage ../development/python-modules/psrpcore { };
