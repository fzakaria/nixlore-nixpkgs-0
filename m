From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.libsast: init at 3.1.8
Date: Fri, 22 Aug 2025 17:25:15 +0000
Message-ID: <435936.patch.d5e6a6114c64@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/d5e6a6114c64eba569abdea92f41f8cace4c1e1d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libsast/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsast/default.nix

diff --git a/pkgs/development/python-modules/libsast/default.nix b/pkgs/development/python-modules/libsast/default.nix
new file mode 100644
index 000000000000..96fba1b4b85a
--- /dev/null
+++ b/pkgs/development/python-modules/libsast/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  poetry-core,
+  billiard,
+  pyyaml,
+  requests,
+  pytestCheckHook,
+  semgrep,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libsast";
+  version = "3.1.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ajinabraham";
+    repo = "libsast";
+    tag = finalAttrs.version;
+    hash = "sha256-PG4rA+13CKp9JT1rPvQZp1DWIcLL37NOWRRs/vB/bGE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    poetry-core
+    billiard
+    pyyaml
+    requests
+  ];
+
+  pythonImportsCheck = [ "libsast" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    semgrep
+  ];
+
+  disabledTests = [
+    # requires internet
+    "test_load_url"
+    "test_semgrep"
+  ];
+
+  meta = {
+    description = "Generic SAST Library";
+    homepage = "https://github.com/ajinabraham/libsast";
+    changelog = "https://github.com/ajinabraham/libsast/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ac5aae77c8a..fa30fb6f82c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9740,6 +9740,8 @@ self: super: with self; {
 
   libsass = callPackage ../development/python-modules/libsass { inherit (pkgs) libsass; };
 
+  libsast = callPackage ../development/python-modules/libsast { };
+
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
   libsbml = toPythonModule (
