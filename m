From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.vacuum-map-parser-viomi: init at 0.1.3
Date: Mon, 19 Oct 2026 20:18:28 +0000
Message-ID: <576102.patch.210be17c3955@nixpkgs.nixlore.dev>
In-Reply-To: <576102@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102/commits/210be17c3955f128537e33db1e158c8c2df11c8e
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-viomi/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix
new file mode 100644
index 000000000000..f1222fe10f2c
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix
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
+  pname = "vacuum-map-parser-viomi";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Python-package-vacuum-map-parser-viomi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ritPucFznZvqgvCmp2RJ6SoGJko6LHL74ecSDhu7JG0=";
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
+    "vacuum_map_parser_viomi"
+    "vacuum_map_parser_viomi.map_data_parser"
+  ];
+
+  meta = {
+    description = "Functionalities for Viomi vacuum map parsing";
+    homepage = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-viomi";
+    changelog = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-viomi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd425b06cc99..b8911f571474 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22386,6 +22386,8 @@ self: super: with self; {
 
   vacuum-map-parser-roidmi = callPackage ../development/python-modules/vacuum-map-parser-roidmi { };
 
+  vacuum-map-parser-viomi = callPackage ../development/python-modules/vacuum-map-parser-viomi { };
+
   vacuum-map-parser-xiaomi = callPackage ../development/python-modules/vacuum-map-parser-xiaomi { };
 
   valhallaapi = callPackage ../development/python-modules/valhallaapi { };
