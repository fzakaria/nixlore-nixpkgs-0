From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.vacuum-map-parser-dreame: init at 0.1.3
Date: Mon, 19 Oct 2026 20:18:25 +0000
Message-ID: <576102.patch.00021e4fe04a@nixpkgs.nixlore.dev>
In-Reply-To: <576102@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102/commits/00021e4fe04a88ca02d70e496176e932ad0f4cdd
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-dreame/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix b/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix
new file mode 100644
index 000000000000..9a79dd272665
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pillow,
+  pycryptodome,
+  pyprojectVersionPatchHook,
+  vacuum-map-parser-base,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vacuum-map-parser-dreame";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Python-package-vacuum-map-parser-dreame";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7ZuyRK5KKlul+VycH6lQFRJVKCT4AUFXjeY+t4sHqtk=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [
+    pillow
+    pycryptodome
+    vacuum-map-parser-base
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "vacuum_map_parser_dreame"
+    "vacuum_map_parser_dreame.map_data_parser"
+  ];
+
+  meta = {
+    description = "Functionalities for Dreame vacuum map parsing";
+    homepage = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-dreame";
+    changelog = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-dreame/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48c23b861ef1..f790bd2ea70a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22376,6 +22376,8 @@ self: super: with self; {
 
   vacuum-map-parser-base = callPackage ../development/python-modules/vacuum-map-parser-base { };
 
+  vacuum-map-parser-dreame = callPackage ../development/python-modules/vacuum-map-parser-dreame { };
+
   vacuum-map-parser-roborock =
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
