From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nanobind-backend: init at 1.0.0
Date: Mon, 31 Aug 2026 13:14:00 +0000
Message-ID: <558388.patch.a8146d9e4fe6@nixpkgs.nixlore.dev>
In-Reply-To: <558388@nixpkgs.nixlore.dev>
References: <558388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558388/commits/a8146d9e4fe6bf9967de5c1ffb5f5ce5482759e7
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nanobind.readthedocs.io/en/latest/split_mode.html

Assisted-by: Pi:gpt-5.6-sol
---
 .../nanobind-backend/default.nix              | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/nanobind-backend/default.nix

diff --git a/pkgs/development/python-modules/nanobind-backend/default.nix b/pkgs/development/python-modules/nanobind-backend/default.nix
new file mode 100644
index 000000000000..543eb55de4d2
--- /dev/null
+++ b/pkgs/development/python-modules/nanobind-backend/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  isPyPy,
+
+  # build-system
+  cmake,
+  ninja,
+  scikit-build-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nanobind-backend";
+  version = "1.0.0";
+  pyproject = true;
+
+  disabled = isPyPy;
+
+  src = fetchFromGitHub {
+    owner = "wjakob";
+    repo = "nanobind";
+    tag = "v3.0.1";
+    fetchSubmodules = true;
+    hash = "sha256-VjH2cxjWctd99puD4U1ebnkQZaXF/t3ydtIHroV3BAI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/nanobind-backend";
+
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
+  ];
+
+  dontUseCmakeBuildDir = true;
+
+  pythonImportsCheck = [
+    "nanobind_backend"
+    "nanobind_backend._nb_backend_v1"
+  ];
+
+  meta = {
+    description = "Compiled nanobind backend for extensions built in split mode";
+    homepage = "https://github.com/wjakob/nanobind";
+    changelog = "https://github.com/wjakob/nanobind/blob/v3.0.1/docs/changelog.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ parras ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 451eb04d30b6..dc20d71474c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11771,6 +11771,8 @@ self: super: with self; {
 
   nanobind = callPackage ../development/python-modules/nanobind { };
 
+  nanobind-backend = callPackage ../development/python-modules/nanobind-backend { };
+
   nanoeigenpy = callPackage ../development/python-modules/nanoeigenpy { };
 
   nanoemoji = callPackage ../development/python-modules/nanoemoji { };
