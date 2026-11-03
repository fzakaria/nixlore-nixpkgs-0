From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mvcrender: init at 0.2.5
Date: Tue, 03 Nov 2026 01:03:28 +0000
Message-ID: <582498.patch.86a75ae91ae8@nixpkgs.nixlore.dev>
In-Reply-To: <582498@nixpkgs.nixlore.dev>
References: <582498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582498/commits/86a75ae91ae82a13d4f978ddedb7f50abbbd850f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mvcrender/default.nix      | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/mvcrender/default.nix

diff --git a/pkgs/development/python-modules/mvcrender/default.nix b/pkgs/development/python-modules/mvcrender/default.nix
new file mode 100644
index 000000000000..e9847cdacc47
--- /dev/null
+++ b/pkgs/development/python-modules/mvcrender/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  numpy,
+  pyprojectVersionPatchHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mvcrender";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sca075";
+    repo = "mvcrender";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7DFPZPzGR21yFpwTKcBhO9F+Lpc9pqJmAioawQLDdPM=";
+  };
+
+  build-system = [
+    numpy
+    setuptools
+  ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [ numpy ];
+
+  # The repository only contains manual tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mvcrender"
+    "mvcrender.autocrop"
+    "mvcrender.blend"
+    "mvcrender.draw"
+    "mvcrender.material"
+    "mvcrender.rooms"
+  ];
+
+  meta = {
+    description = "High-performance C extensions for image processing";
+    homepage = "https://github.com/sca075/mvcrender";
+    changelog = "https://github.com/sca075/mvcrender/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa03991a627b..675f27765e59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11515,6 +11515,8 @@ self: super: with self; {
 
   mutf8 = callPackage ../development/python-modules/mutf8 { };
 
+  mvcrender = callPackage ../development/python-modules/mvcrender { };
+
   mvg = callPackage ../development/python-modules/mvg { };
 
   mwcli = callPackage ../development/python-modules/mwcli { };
