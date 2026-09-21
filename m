From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.raygeo: init at 1.53.0
Date: Mon, 21 Sep 2026 11:47:59 +0000
Message-ID: <565514.patch.54b54d76fdfc@nixpkgs.nixlore.dev>
In-Reply-To: <565514@nixpkgs.nixlore.dev>
References: <565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565514/commits/54b54d76fdfcc39292eab1f3394b20af70a59ea6
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2D/3D geometry library implemented in Rust via PyO3. Needed by rayforge,
which is added in this same pull request.

https://github.com/barebaric/raygeo

Assisted-by: Claude Code (claude-opus-5)
---
 .../python-modules/raygeo/default.nix         | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/raygeo/default.nix

diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
new file mode 100644
index 000000000000..0a3922e2374a
--- /dev/null
+++ b/pkgs/development/python-modules/raygeo/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cargo,
+  rustc,
+  rustPlatform,
+  msgpack,
+  numpy,
+  dejavu_fonts,
+  makeFontsConf,
+  pycairo,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "raygeo";
+  version = "1.53.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-J+K+dj+72RLkV2DQgbGMQanf23HdQnHfBYkTRnC9F5w=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-svCZ63IdEbb7wIXPX9n2zsXyG88d49/LIzSjv4LbEgE=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+  ];
+
+  dependencies = [
+    msgpack
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pycairo
+    pytestCheckHook
+  ];
+
+  # The text-to-geometry tests render with the DejaVu Sans family and the
+  # layout tests derive their assertions from real glyph metrics.
+  env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ dejavu_fonts ]; };
+
+  pythonImportsCheck = [ "raygeo" ];
+
+  meta = {
+    description = "High-performance 2D/3D geometry library backed by Rust";
+    homepage = "https://github.com/barebaric/raygeo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6357c637b6e4..89af138c6e56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17815,6 +17815,8 @@ self: super: with self; {
 
   ray = callPackage ../development/python-modules/ray { };
 
+  raygeo = callPackage ../development/python-modules/raygeo { };
+
   raylib = callPackage ../development/python-modules/raylib { inherit (pkgs) raylib; };
 
   razdel = callPackage ../development/python-modules/razdel { };
