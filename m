From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.torchimplicit: init at 0.1.0
Date: Thu, 20 Aug 2026 11:33:51 +0000
Message-ID: <554670.patch.dac65fbb3194@nixpkgs.nixlore.dev>
In-Reply-To: <554670@nixpkgs.nixlore.dev>
References: <554670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554670/commits/dac65fbb319485e68d367c32b47c96606f8891da
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchimplicit/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchimplicit/default.nix

diff --git a/pkgs/development/python-modules/torchimplicit/default.nix b/pkgs/development/python-modules/torchimplicit/default.nix
new file mode 100644
index 000000000000..356e58047b84
--- /dev/null
+++ b/pkgs/development/python-modules/torchimplicit/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  torchlensmaker,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  torch,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torchimplicit";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  inherit (torchlensmaker)
+    src
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/torchimplicit";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    torch
+  ];
+
+  pythonImportsCheck = [
+    "torchimplicit"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Implicit 2D and 3D surfaces in PyTorch";
+
+    inherit (torchlensmaker.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99f7acc44c1e..88035624401b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20866,6 +20866,8 @@ self: super: with self; {
 
   torcheval = callPackage ../development/python-modules/torcheval { };
 
+  torchimplicit = callPackage ../development/python-modules/torchimplicit { };
+
   torchinfo = callPackage ../development/python-modules/torchinfo { };
 
   torchio = callPackage ../development/python-modules/torchio { };
