From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Tue, 30 Jun 2026 08:57:33 +0000
Message-ID: <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
In-Reply-To: <536963@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963/commits/19f506216e3dc7d5bd8241aaa8360618c1ec494d
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/metbrewer/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/metbrewer/default.nix

diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
new file mode 100644
index 000000000000..e6fdcff6c6d3
--- /dev/null
+++ b/pkgs/development/python-modules/metbrewer/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # dependencies
+  colour,
+  matplotlib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "metbrewer";
+  version = "0-unstable-2025-01-03";
+  format = "setuptools";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "BlakeRMills";
+    repo = "MetBrewer";
+    rev = "58839e5ac7c7d604c8704581f7b201a29986b814";
+    hash = "sha256-yjK067ICn9ZoPAKkTbbTnO6TA0d0xNRRwQ1hOC2I2E4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/Python";
+
+  dependencies = [
+    colour
+    matplotlib
+  ];
+
+  pythonImportsCheck = [
+    "met_brewer"
+  ];
+
+  meta = {
+    homepage = "https://github.com/BlakeRMills/MetBrewer";
+    description = "Palettes inspired by works at the Metropolitan Museum of Art in New York.";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ grandjeanlab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e4d095655c1..50cb9ea19cce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10080,6 +10080,8 @@ self: super: with self; {
 
   metawear = callPackage ../development/python-modules/metawear { };
 
+  metbrewer = callPackage ../development/python-modules/metbrewer { };
+
   meteo-lt-pkg = callPackage ../development/python-modules/meteo-lt-pkg { };
 
   meteoalertapi = callPackage ../development/python-modules/meteoalertapi { };
