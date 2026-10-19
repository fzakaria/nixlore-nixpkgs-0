From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.vacuum-map-parser-ijai: init at 0.1.1
Date: Mon, 19 Oct 2026 20:18:26 +0000
Message-ID: <576102.patch.66f28424bfb7@nixpkgs.nixlore.dev>
In-Reply-To: <576102@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102/commits/66f28424bfb7e7d51103c3ead63d8c396add23e2
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-ijai/default.nix        | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
new file mode 100644
index 000000000000..ee5496653126
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pillow,
+  protobuf,
+  pycryptodome,
+  pyprojectVersionPatchHook,
+  vacuum-map-parser-base,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vacuum-map-parser-ijai";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maksp86";
+    repo = "Python-package-vacuum-map-parser-ijai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SF5v4QlOHV4JSZgawW6XW08wQWXPCeP1oXwlKrHhkKs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [
+    pillow
+    # not declared upstream, imported by the generated RobotMap_pb2
+    protobuf
+    pycryptodome
+    vacuum-map-parser-base
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "vacuum_map_parser_ijai"
+    "vacuum_map_parser_ijai.map_data_parser"
+  ];
+
+  meta = {
+    description = "Functionalities for Ijai vacuum map parsing";
+    homepage = "https://github.com/maksp86/Python-package-vacuum-map-parser-ijai";
+    changelog = "https://github.com/maksp86/Python-package-vacuum-map-parser-ijai/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f790bd2ea70a..e2707ffe5525 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22378,6 +22378,8 @@ self: super: with self; {
 
   vacuum-map-parser-dreame = callPackage ../development/python-modules/vacuum-map-parser-dreame { };
 
+  vacuum-map-parser-ijai = callPackage ../development/python-modules/vacuum-map-parser-ijai { };
+
   vacuum-map-parser-roborock =
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
