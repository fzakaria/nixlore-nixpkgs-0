From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.entroly-core: init at 0.19.13
Date: Thu, 21 May 2026 13:48:38 +0000
Message-ID: <522662.patch.c5eeb8cbf0ae@nixpkgs.nixlore.dev>
In-Reply-To: <522662@nixpkgs.nixlore.dev>
References: <522662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522662/commits/c5eeb8cbf0ae01da0901ade81793f29d07ada759
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/entroly-core/default.nix   | 48 +++++++++++++++++++
 .../python-modules/entroly/default.nix        | 38 +++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/entroly-core/default.nix
 create mode 100644 pkgs/development/python-modules/entroly/default.nix

diff --git a/pkgs/development/python-modules/entroly-core/default.nix b/pkgs/development/python-modules/entroly-core/default.nix
new file mode 100644
index 000000000000..adbe1a4aac00
--- /dev/null
+++ b/pkgs/development/python-modules/entroly-core/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "entroly-core";
+  version = "0.19.13";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "juyterman1000";
+    repo = "entroly";
+    rev = "entroly-v${version}";
+    hash = "sha256-Nh0BSTLDwVk373kn9JDW/tCpWXPU6n7GH93zCcshCI0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    src = "${src}/entroly-core";
+    pname = "${pname}-vendor";
+    inherit version;
+    hash = "sha256-DCIuTYd55rdHSY3BUhGxagDJDJPncnu6W0sQmeUINJY=";
+  };
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  postUnpack = ''
+    export sourceRoot="source/entroly-core"
+    chmod -R u+w "$sourceRoot"
+  '';
+
+  pythonImportsCheck = [ "entroly_core" ];
+
+  meta = {
+    description = "Information-theoretic context optimization for AI coding agents";
+    homepage = "https://github.com/juyterman1000/entroly/entroly-core";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.guelakais ];
+  };
+}
diff --git a/pkgs/development/python-modules/entroly/default.nix b/pkgs/development/python-modules/entroly/default.nix
new file mode 100644
index 000000000000..c0dd752c6a2d
--- /dev/null
+++ b/pkgs/development/python-modules/entroly/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  mcp,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "entroly";
+  version = "0.19.13";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "juyterman1000";
+    repo = "entroly";
+    rev = "entroly-v${version}";
+
+    hash = "sha256-Nh0BSTLDwVk373kn9JDW/tCpWXPU6n7GH93zCcshCI0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ mcp ];
+
+  pythonImportsCheck = [ "entroly" ];
+
+  meta = {
+    description = "Information-theoretic context optimization for AI coding agents";
+    homepage = "https://github.com/juyterman1000/entroly";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.guelakais ];
+    mainProgram = "entroly";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ea6e0ad256..3d1aea132934 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16898,6 +16898,10 @@ self: super: with self; {
 
   relatorio = callPackage ../development/python-modules/relatorio { };
 
+  entroly = callPackage ../development/python-modules/entroly { };
+
+  entroly-core = callPackage ../development/python-modules/entroly-core { };
+
   releases = callPackage ../development/python-modules/releases { };
 
   remarshal = callPackage ../development/python-modules/remarshal { };
