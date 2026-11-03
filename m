From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.valetudo-map-parser: 0.3.5
Date: Tue, 03 Nov 2026 01:03:29 +0000
Message-ID: <582498.patch.a9c5e13db9b8@nixpkgs.nixlore.dev>
In-Reply-To: <582498@nixpkgs.nixlore.dev>
References: <582498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582498/commits/a9c5e13db9b828c9e1c351bb114cb8e5a80c7a36
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../valetudo-map-parser/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/valetudo-map-parser/default.nix

diff --git a/pkgs/development/python-modules/valetudo-map-parser/default.nix b/pkgs/development/python-modules/valetudo-map-parser/default.nix
new file mode 100644
index 000000000000..8bf90819db6a
--- /dev/null
+++ b/pkgs/development/python-modules/valetudo-map-parser/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mvcrender,
+  numpy,
+  pillow,
+  poetry-core,
+  scipy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "valetudo-map-parser";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sca075";
+    repo = "Python-package-valetudo-map-parser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9u7LnACkj6LiIFQ+JktqCTbiB4yw7Y31NwuEJlZ1FNE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    mvcrender
+    numpy
+    pillow
+    scipy
+  ];
+
+  # The upstream's test suite is not well maintained
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "valetudo_map_parser"
+    "valetudo_map_parser.conga_handler"
+    "valetudo_map_parser.hypfer_handler"
+    "valetudo_map_parser.rand256_handler"
+    "valetudo_map_parser.rooms_handler"
+  ];
+
+  meta = {
+    description = "Parse Valetudo vacuum map data into images";
+    homepage = "https://github.com/sca075/Python-package-valetudo-map-parser";
+    changelog = "https://github.com/sca075/Python-package-valetudo-map-parser/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 675f27765e59..d0e5240cf171 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22394,6 +22394,8 @@ self: super: with self; {
 
   vacuum-map-parser-xiaomi = callPackage ../development/python-modules/vacuum-map-parser-xiaomi { };
 
+  valetudo-map-parser = callPackage ../development/python-modules/valetudo-map-parser { };
+
   valhallaapi = callPackage ../development/python-modules/valhallaapi { };
 
   validate-email = callPackage ../development/python-modules/validate-email { };
