From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.atheris: init at 3.0.0
Date: Sun, 12 Apr 2026 23:01:50 +0000
Message-ID: <509412.patch.bd225225d0d2@nixpkgs.nixlore.dev>
In-Reply-To: <509412@nixpkgs.nixlore.dev>
References: <509412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509412/commits/bd225225d0d2129e595c05d2a181bc96adb8c559
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coverage-guided Python fuzzing engine

https://github.com/google/atheris
---
 .../python-modules/atheris/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/atheris/default.nix

diff --git a/pkgs/development/python-modules/atheris/default.nix b/pkgs/development/python-modules/atheris/default.nix
new file mode 100644
index 000000000000..a82e4f73855d
--- /dev/null
+++ b/pkgs/development/python-modules/atheris/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  llvmPackages,
+  pybind11,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "atheris";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "atheris";
+    tag = finalAttrs.version;
+    hash = "sha256-8+L39z8VV3lG8NBEUajHmhq8mRp3OiiBbeVxl7nHrD0=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ pybind11 ];
+
+  postPatch = ''
+    patchShebangs setup_utils
+  '';
+
+  # Extracted from find_libfuzzer.sh
+  env.LIBFUZZER_LIB = "${llvmPackages.compiler-rt}/lib/linux/libclang_rt.fuzzer_no_main-${stdenv.hostPlatform.linuxArch}.a";
+
+  pythonImportsCheck = [ "atheris" ];
+
+  meta = {
+    description = "Coverage-guided Python fuzzing engine";
+    homepage = "https://github.com/google/atheris";
+    changelog = "https://github.com/google/atheris/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..90fe8ce1a4d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1182,6 +1182,8 @@ self: super: with self; {
 
   atenpdu = callPackage ../development/python-modules/atenpdu { };
 
+  atheris = callPackage ../development/python-modules/atheris { };
+
   atlassian-python-api = callPackage ../development/python-modules/atlassian-python-api { };
 
   atom = callPackage ../development/python-modules/atom { };
