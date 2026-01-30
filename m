From: "dady8889" <dady8889@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.vacuum-map-parser-dreame: init at 0.1.3
Date: Fri, 30 Jan 2026 23:13:26 +0000
Message-ID: <485498.patch.07624d4ff868@nixpkgs.nixlore.dev>
In-Reply-To: <485498@nixpkgs.nixlore.dev>
References: <485498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485498/commits/07624d4ff868b33fa76945e89ce877cc2e7a0844
X-GitHub-Login: dady8889
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-dreame/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix b/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix
new file mode 100644
index 000000000000..867e39b17132
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  poetry-core,
+  pillow,
+  vacuum-map-parser-base,
+  pycryptodome,
+}:
+
+buildPythonPackage rec {
+  pname = "vacuum-map-parser-dreame";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Python-package-${pname}";
+    tag = "v${version}";
+    hash = "sha256-7ZuyRK5KKlul+VycH6lQFRJVKCT4AUFXjeY+t4sHqtk=";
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
+    pycryptodome
+    vacuum-map-parser-base
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "vacuum_map_parser_dreame" ];
+
+  meta = {
+    description = "Functionalities for Dreame vacuum map parsing";
+    homepage = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-dreame";
+    changelog = "https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-dreame/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ dady8889 ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d590ca186700..00ac9e2fc700 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20320,6 +20320,8 @@ self: super: with self; {
 
   vacuum-map-parser-base = callPackage ../development/python-modules/vacuum-map-parser-base { };
 
+  vacuum-map-parser-dreame = callPackage ../development/python-modules/vacuum-map-parser-dreame { };
+
   vacuum-map-parser-roborock =
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
