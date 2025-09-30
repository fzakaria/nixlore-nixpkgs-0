From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kicost: init at 1.1.20
Date: Tue, 30 Sep 2025 17:57:37 +0000
Message-ID: <447551.patch.dfd5ecb3acdd@nixpkgs.nixlore.dev>
In-Reply-To: <447551@nixpkgs.nixlore.dev>
References: <447551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447551/commits/dfd5ecb3acdd6c780c24c6e8ff71c9bb77967db3
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kicost/default.nix         | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicost/default.nix

diff --git a/pkgs/development/python-modules/kicost/default.nix b/pkgs/development/python-modules/kicost/default.nix
new file mode 100644
index 000000000000..14da2ad64542
--- /dev/null
+++ b/pkgs/development/python-modules/kicost/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  beautifulsoup4,
+  lxml,
+  xlsxwriter,
+  tqdm,
+  requests,
+  validators,
+  wxpython,
+  colorama,
+  pyyaml,
+  setuptools,
+  kicost-digikey-api-v4,
+  kicost-digikey-api-v3,
+  distutils,
+  xlsx2csv,
+  unzip,
+}:
+buildPythonPackage rec {
+  pname = "kicost";
+  version = "1.1.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hildogjr";
+    repo = "kicost";
+    tag = "v${version}";
+    hash = "sha256-2cJIiF8rZ0mHCO4aCTLTTazLBfGAlcj9u8HvRs5robs=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "kicost" ];
+
+  dependencies = [
+    beautifulsoup4
+    lxml
+    xlsxwriter
+    tqdm
+    requests
+    validators
+    wxpython
+    colorama
+    pyyaml
+    kicost-digikey-api-v4
+    kicost-digikey-api-v3
+    distutils
+  ];
+
+  meta = {
+    description = "Build cost spreadsheets for a KiCAD project";
+    homepage = "https://hildogjr.github.io/KiCost/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kiranshila ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd93bce55693..3f9d950dce50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14897,6 +14897,8 @@ with pkgs;
 
   kicadAddons = recurseIntoAttrs (callPackage ../applications/science/electronics/kicad/addons { });
 
+  kicost = with python3Packages; toPythonApplication kicost;
+
   librepcb = qt6Packages.callPackage ../applications/science/electronics/librepcb { };
 
   ngspice = libngspice.override {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64491a4ea5d6..c40160d9e391 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7759,6 +7759,8 @@ self: super: with self; {
 
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
+  kicost = callPackage ../development/python-modules/kicost { };
+
   kicost-digikey-api-v3 = callPackage ../development/python-modules/kicost-digikey-api-v3 { };
 
   kicost-digikey-api-v4 = callPackage ../development/python-modules/kicost-digikey-api-v4 { };
