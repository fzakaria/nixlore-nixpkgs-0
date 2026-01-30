From: "dady8889" <dady8889@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.vacuum-map-parser-viomi: init at 0.1.3
Date: Fri, 30 Jan 2026 23:13:29 +0000
Message-ID: <485498.patch.1f9f81027239@nixpkgs.nixlore.dev>
In-Reply-To: <485498@nixpkgs.nixlore.dev>
References: <485498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485498/commits/1f9f810272391b74f2fefee6a9f009144b8a29f5
X-GitHub-Login: dady8889
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-viomi/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix
new file mode 100644
index 000000000000..c9b86f97125e
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix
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
+  pname = "vacuum-map-parser-viomi";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Python-package-${pname}";
+    tag = "v${version}";
+    hash = "sha256-ritPucFznZvqgvCmp2RJ6SoGJko6LHL74ecSDhu7JG0=";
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
+  pythonImportsCheck = [ "vacuum_map_parser_viomi" ];
+
+  meta = {
+    description = "Functionalities for Viomi vacuum map parsing";
+    homepage = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-viomi";
+    changelog = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-viomi/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ dady8889 ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdaec6a2fca0..567de0e40814 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20330,6 +20330,8 @@ self: super: with self; {
 
   vacuum-map-parser-roidmi = callPackage ../development/python-modules/vacuum-map-parser-roidmi { };
 
+  vacuum-map-parser-viomi = callPackage ../development/python-modules/vacuum-map-parser-viomi { };
+
   validate-email = callPackage ../development/python-modules/validate-email { };
 
   validator-collection = callPackage ../development/python-modules/validator-collection { };
