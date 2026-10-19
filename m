From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.vacuum-map-parser-roidmi: init at 0.1.3
Date: Mon, 19 Oct 2026 20:18:27 +0000
Message-ID: <576102.patch.0dd18b693c1c@nixpkgs.nixlore.dev>
In-Reply-To: <576102@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102/commits/0dd18b693c1cabc162db68f4d4bf47a7d9ce0d72
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-roidmi/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix
new file mode 100644
index 000000000000..3fbf3c873d88
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pillow,
+  pyprojectVersionPatchHook,
+  vacuum-map-parser-base,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vacuum-map-parser-roidmi";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Python-package-vacuum-map-parser-roidmi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E4DCvDQRrdueGnKbY3D+Oh/hvr8hcW5FZF3Of0Vbvs4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [
+    pillow
+    vacuum-map-parser-base
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "vacuum_map_parser_roidmi"
+    "vacuum_map_parser_roidmi.map_data_parser"
+  ];
+
+  meta = {
+    description = "Functionalities for Roidmi vacuum map parsing";
+    homepage = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-roidmi";
+    changelog = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-roidmi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2707ffe5525..cd425b06cc99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22384,6 +22384,8 @@ self: super: with self; {
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
 
+  vacuum-map-parser-roidmi = callPackage ../development/python-modules/vacuum-map-parser-roidmi { };
+
   vacuum-map-parser-xiaomi = callPackage ../development/python-modules/vacuum-map-parser-xiaomi { };
 
   valhallaapi = callPackage ../development/python-modules/valhallaapi { };
