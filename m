From: "dady8889" <dady8889@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.vacuum-map-parser-roidmi: init at 0.1.3
Date: Fri, 30 Jan 2026 23:13:28 +0000
Message-ID: <485498.patch.8965f97cb4f7@nixpkgs.nixlore.dev>
In-Reply-To: <485498@nixpkgs.nixlore.dev>
References: <485498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485498/commits/8965f97cb4f71c5d798599a4e5adac0b23e7298d
X-GitHub-Login: dady8889
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-roidmi/default.nix      | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix
new file mode 100644
index 000000000000..dc8111d50deb
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-roidmi/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  poetry-core,
+  pillow,
+  vacuum-map-parser-base,
+}:
+
+buildPythonPackage rec {
+  pname = "vacuum-map-parser-roidmi";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Python-package-${pname}";
+    tag = "v${version}";
+    hash = "sha256-E4DCvDQRrdueGnKbY3D+Oh/hvr8hcW5FZF3Of0Vbvs4=";
+  };
+
+  postPatch = ''
+    # Upstream doesn't set a version in the pyproject.toml file
+    substituteInPlace pyproject.toml \
+      --replace "0.0.0" "${version}"
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pillow
+    vacuum-map-parser-base
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "vacuum_map_parser_roidmi" ];
+
+  meta = {
+    description = "Functionalities for Roidmi vacuum map parsing";
+    homepage = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-roidmi";
+    changelog = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-roidmi/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ dady8889 ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1af0ce576c75..bdaec6a2fca0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20328,6 +20328,8 @@ self: super: with self; {
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
 
+  vacuum-map-parser-roidmi = callPackage ../development/python-modules/vacuum-map-parser-roidmi { };
+
   validate-email = callPackage ../development/python-modules/validate-email { };
 
   validator-collection = callPackage ../development/python-modules/validator-collection { };
