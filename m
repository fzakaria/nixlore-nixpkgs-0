From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.raydriver: init at 0.5.1
Date: Thu, 12 Nov 2026 16:29:38 +0000
Message-ID: <587263.patch.d92f9636e636@nixpkgs.nixlore.dev>
In-Reply-To: <587263@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263/commits/d92f9636e636f2ba12b2f59fae003beb536354a5
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/raydriver/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/raydriver/default.nix

diff --git a/pkgs/development/python-modules/raydriver/default.nix b/pkgs/development/python-modules/raydriver/default.nix
new file mode 100644
index 000000000000..02041d0e4520
--- /dev/null
+++ b/pkgs/development/python-modules/raydriver/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cargo,
+  rustc,
+  rustPlatform,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "raydriver";
+  version = "0.5.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-HtZnv6TISG1OaK9+K69I+f/RqOemagozVzWLjB21yMc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-W5Oj+tpr2fSUtb1vGPl/ZMvSJENG21NEtCCRdr2I+vE=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "raydriver" ];
+
+  meta = {
+    description = "Rust-native machine drivers for Rayforge, with Python bindings";
+    homepage = "https://github.com/barebaric/raydriver";
+    license = lib.licenses.mit;
+    mainProgram = "raydriver";
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b357da42c088..e32779af736d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18072,6 +18072,8 @@ self: super: with self; {
 
   ray = callPackage ../development/python-modules/ray { };
 
+  raydriver = callPackage ../development/python-modules/raydriver { };
+
   raygeo = callPackage ../development/python-modules/raygeo { };
 
   raylib = callPackage ../development/python-modules/raylib { inherit (pkgs) raylib; };
