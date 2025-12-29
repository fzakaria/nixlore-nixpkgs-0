From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.pysenz: init at 1.0.2
Date: Mon, 29 Dec 2025 22:48:28 +0000
Message-ID: <475170.patch.e62fb3c1a881@nixpkgs.nixlore.dev>
In-Reply-To: <475170@nixpkgs.nixlore.dev>
References: <475170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475170/commits/e62fb3c1a8813438395c2ac6e311c7c896c41a7d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysenz/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysenz/default.nix

diff --git a/pkgs/development/python-modules/pysenz/default.nix b/pkgs/development/python-modules/pysenz/default.nix
new file mode 100644
index 000000000000..7b6729592a3a
--- /dev/null
+++ b/pkgs/development/python-modules/pysenz/default.nix
@@ -0,0 +1,41 @@
+{
+  authlib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pysenz";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nordicopen";
+    repo = "pysenz";
+    tag = "v${version}";
+    hash = "sha256-gS9dsGQ8waOlUbHWHiJbQrvh4RdFb4SNEH4J4TbT2x8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    authlib
+    httpx
+  ];
+
+  pythonImportsCheck = [ "pysenz" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/nordicopen/pysenz/releases/tag/${src.tag}";
+    description = "Async Typed Python package for the Chemelex (nVent) RAYCHEM SENZ RestAPI";
+    homepage = "https://github.com/nordicopen/pysenz";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a68cb79f7af..647491c04be9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14544,6 +14544,8 @@ self: super: with self; {
 
   pysensors = callPackage ../development/python-modules/pysensors { };
 
+  pysenz = callPackage ../development/python-modules/pysenz { };
+
   pysequoia = callPackage ../development/python-modules/pysequoia { };
 
   pyserial = callPackage ../development/python-modules/pyserial { };
