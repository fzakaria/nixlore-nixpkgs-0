From: "dady8889" <dady8889@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.vacuum-map-parser-ijai: init at 0.1.0
Date: Fri, 30 Jan 2026 23:13:27 +0000
Message-ID: <485498.patch.a5ddc8a904eb@nixpkgs.nixlore.dev>
In-Reply-To: <485498@nixpkgs.nixlore.dev>
References: <485498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485498/commits/a5ddc8a904ebbefb9306082430313eb9fd26c80d
X-GitHub-Login: dady8889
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
index 000000000000..93d64a1fa0b7
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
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
+  pname = "vacuum-map-parser-ijai";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "maksp86";
+    repo = "Python-package-${pname}";
+    tag = "v${version}";
+    hash = "sha256-mxLEfpifPBR5gYbxskpviaj4k7S2OImh0wyfpy6aXv0=";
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
+  pythonImportsCheck = [ "vacuum_map_parser_ijai" ];
+
+  meta = {
+    description = "Functionalities for Ijai vacuum map parsing";
+    homepage = "https://github.com/maksp86/Python-package-vacuum-map-parser-ijai";
+    changelog = "https://github.com/maksp86/Python-package-vacuum-map-parser-ijai/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ dady8889 ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00ac9e2fc700..1af0ce576c75 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20322,6 +20322,8 @@ self: super: with self; {
 
   vacuum-map-parser-dreame = callPackage ../development/python-modules/vacuum-map-parser-dreame { };
 
+  vacuum-map-parser-ijai = callPackage ../development/python-modules/vacuum-map-parser-ijai { };
+
   vacuum-map-parser-roborock =
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
