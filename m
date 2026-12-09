From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.comrak: init at 0.0.16
Date: Wed, 09 Dec 2026 21:40:28 +0000
Message-ID: <600034.patch.871af070a7a6@nixpkgs.nixlore.dev>
In-Reply-To: <600034@nixpkgs.nixlore.dev>
References: <600034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600034/commits/871af070a7a66da6a33d349e8ffa044ee2bb50f3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comrak/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/comrak/default.nix

diff --git a/pkgs/development/python-modules/comrak/default.nix b/pkgs/development/python-modules/comrak/default.nix
new file mode 100644
index 000000000000..7f0ca4040024
--- /dev/null
+++ b/pkgs/development/python-modules/comrak/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  cargo,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+  rustc,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comrak";
+  version = "0.0.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lmmx";
+    repo = "comrak";
+    tag = "py-${finalAttrs.version}";
+    hash = "sha256-W2cZvE1zP+moM6q/LsGzWTdR7oXyoKmY4cnyyhU3CcA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-FVburduePJwF8CdaEo0gn7wVqJUDJwYX7QOngPal/fw=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  pythonImportsCheck = [
+    "comrak"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python bindings for the Comrak Rust library, a fast CommonMark/GFM parser";
+    homepage = "https://github.com/lmmx/comrak";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..a509f1259e48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3577,6 +3577,8 @@ self: super: with self; {
 
   comet-ml = callPackage ../development/python-modules/comet-ml { };
 
+  comrak = callPackage ../development/python-modules/comrak { };
+
   cometblue-lite = callPackage ../development/python-modules/cometblue-lite { };
 
   cometx = callPackage ../development/python-modules/cometx { };
