From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastnanoid: init at 0.4.3
Date: Tue, 01 Sep 2026 12:28:11 +0000
Message-ID: <558778.patch.747c1123b668@nixpkgs.nixlore.dev>
In-Reply-To: <558778@nixpkgs.nixlore.dev>
References: <558778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558778/commits/747c1123b6686f9ea55478fd6f89370733fc9023
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastnanoid/default.nix     | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastnanoid/default.nix

diff --git a/pkgs/development/python-modules/fastnanoid/default.nix b/pkgs/development/python-modules/fastnanoid/default.nix
new file mode 100644
index 000000000000..7f070e7919d8
--- /dev/null
+++ b/pkgs/development/python-modules/fastnanoid/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nanoid,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastnanoid";
+  version = "0.4.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "oliverlambson";
+    repo = "fastnanoid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RQg+Srv/wi1mfRel746UwLTAL22uAt0DJBlXlV9p8dE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-d/BoEl9xfo4+5H+8xQxacpmadAJXlV+92yiKlgoERtk=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeCheckInputs = [
+    nanoid
+    pytestCheckHook
+  ];
+
+  # Skip python/ here as it shadows installed fastnanoid
+  # pytest puts python/ on sys.path so the source tree is imported first
+  enabledTestPaths = [
+    "benchmarks"
+    "tests"
+  ];
+
+  pythonImportsCheck = [ "fastnanoid" ];
+
+  meta = {
+    description = "Tiny, secure URL-friendly, and fast unique string ID generator for Python, written in Rust";
+    homepage = "https://github.com/oliverlambson/fastnanoid";
+    changelog = "https://github.com/oliverlambson/fastnanoid/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f1e98da4130..4aa11df610ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5942,6 +5942,8 @@ self: super: with self; {
 
   fastmri = callPackage ../development/python-modules/fastmri { };
 
+  fastnanoid = callPackage ../development/python-modules/fastnanoid { };
+
   fastnlo-toolkit = toPythonModule (
     pkgs.fastnlo-toolkit.override {
       withPython = true;
