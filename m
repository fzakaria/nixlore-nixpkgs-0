From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.corvid-solver: init at 0.5.3
Date: Tue, 17 Nov 2026 11:13:52 +0000
Message-ID: <589464.patch.b0f4b02b81d0@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/b0f4b02b81d0f6dc74e6374965f28c29a929eb7f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/corvid-solver/default.nix  | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/corvid-solver/default.nix

diff --git a/pkgs/development/python-modules/corvid-solver/default.nix b/pkgs/development/python-modules/corvid-solver/default.nix
new file mode 100644
index 000000000000..67284d75db0a
--- /dev/null
+++ b/pkgs/development/python-modules/corvid-solver/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "corvid-solver";
+  version = "0.5.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FennisRobert";
+    repo = "Corvid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JdHufKI0YbQ9EN+JwIzFksmj76+Op/P07egWi4bdU10=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-vBLkxaInu4vR+agvo7ImfR3LUyGI8k0xGRSDOOD82nM=";
+  };
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  preCheck = ''
+    rm -rf corvid
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    python tests/test_wheel.py
+    python tests/test_api.py
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "corvid"
+  ];
+
+  meta = {
+    description = "Iterative solver for time harmonic Helmholtz problems";
+    homepage = "https://github.com/FennisRobert/Corvid";
+    license = lib.licenses.agpl3Plus;
+    # dependency of emerge
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5011311e170b..15e96141561b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3781,6 +3781,8 @@ self: super: with self; {
 
   corsair-scan = callPackage ../development/python-modules/corsair-scan { };
 
+  corvid-solver = callPackage ../development/python-modules/corvid-solver { };
+
   cose = callPackage ../development/python-modules/cose { };
 
   cot = callPackage ../development/python-modules/cot { inherit (pkgs) qemu; };
